import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../../widgets/dutchpay_amount_input.dart';
import '../../../widgets/dutchpay_bottom_button.dart';
import '../../../widgets/dutchpay_member_tile.dart';
import '../dutchpay/dutchpay_confirm_sheet.dart';
import '../dutchpay/dutchpay_success_screen.dart';
import '../member/member_select_state.dart';
import 'amount_input_provider.dart';

class AmountInputScreen extends ConsumerStatefulWidget {
  final List<DutchpayMember> members;
  final int companionId;

  const AmountInputScreen({
    super.key,
    required this.members,
    required this.companionId,
  });

  @override
  ConsumerState<AmountInputScreen> createState() => _AmountInputScreenState();
}

class _AmountInputScreenState extends ConsumerState<AmountInputScreen> {
  final Map<int, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    for (final member in widget.members) {
      _controllers[member.userId] = TextEditingController();
    }
    Future.microtask(() {
      ref.read(amountInputNotifierProvider.notifier).setMembers(widget.members);
    });
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(amountInputNotifierProvider);
    final totalAmount = state.amounts.values.fold<int>(0, (sum, a) => sum + a);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, size: 28, color: AppColorStyles.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          '금액입력',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColorStyles.textPrimary,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColorStyles.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // 헤더 영역 - 총 금액 표시
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            color: const Color(0xFFF5F5F5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '총 결제 금액',
                  style: PretendardTextStyle.medium(
                    fontSize: 14,
                    color: const Color(0xFF7D7D7D),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${_formatAmount(totalAmount)}원',
                  style: KBODiaGothicTextStyle.medium(
                    fontSize: 28,
                    color: AppColorStyles.black,
                  ),
                ),
              ],
            ),
          ),
          // 멤버 리스트 카드
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColorStyles.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                boxShadow: [
                  BoxShadow(
                    color: AppColorStyles.black.withValues(alpha: 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // 인원 수 표시
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColorStyles.primary100.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${state.members.length}명',
                            style: PretendardTextStyle.medium(
                              fontSize: 13,
                              color: AppColorStyles.primary100,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // 멤버 리스트
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: state.members.length,
                      itemBuilder: (context, index) {
                        final member = state.members[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: DutchpayMemberTile(
                            nickname: member.nickname,
                            profileImageUrl: member.profileImageUrl,
                            trailing: DutchpayAmountInput(
                              controller: _controllers[member.userId],
                              onChanged: (value) {
                                final amount = int.tryParse(value) ?? 0;
                                ref
                                    .read(amountInputNotifierProvider.notifier)
                                    .updateAmount(member.userId, amount);
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  // 하단 버튼
                  SafeArea(
                    top: false,
                    child: DutchpayBottomButton(
                      text: '결제 요청하기',
                      enabled: state.isAllFilled,
                      onPressed: _onSubmit,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _onSubmit() {
    final amounts = ref.read(amountInputNotifierProvider).amounts;
    final confirmMembers = widget.members
        .map((m) => DutchpayConfirmMember(
              nickname: m.nickname,
              profileImageUrl: m.profileImageUrl,
              amount: amounts[m.userId] ?? 0,
            ))
        .toList();
    final totalAmount = confirmMembers.fold<int>(0, (sum, m) => sum + m.amount);

    DutchpayConfirmSheet.show(
      context: context,
      totalAmount: totalAmount,
      members: confirmMembers,
      onConfirm: () async {
        final dutchpayId = await ref
            .read(amountInputNotifierProvider.notifier)
            .createDutchpay(
              companionId: widget.companionId,
              title: '더치페이',
            );
        if (!mounted) return;
        if (dutchpayId == null) {
          final errorMsg = ref.read(amountInputNotifierProvider).errorMessage;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(errorMsg ?? '결제 요청에 실패했습니다'),
              behavior: SnackBarBehavior.floating,
            ),
          );
          return;
        }
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (_) => DutchpaySuccessScreen(
              dutchpayId: dutchpayId,
              companionId: widget.companionId,
            ),
          ),
          (route) => route.isFirst,
        );
      },
    );
  }

  String _formatAmount(int amount) {
    final str = amount.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) buffer.write(',');
      buffer.write(str[i]);
    }
    return buffer.toString();
  }
}
