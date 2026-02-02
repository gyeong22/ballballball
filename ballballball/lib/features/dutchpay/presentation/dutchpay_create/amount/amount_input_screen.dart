import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../../widgets/dutchpay_amount_input.dart';
import '../../../widgets/dutchpay_bottom_button.dart';
import '../dutchpay/dutchpay_confirm_sheet.dart';
import '../../../widgets/dutchpay_member_tile.dart';
import '../dutchpay/dutchpay_success_screen.dart';
import 'amount_input_provider.dart';
import '../member/member_select_state.dart';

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
      ref
          .read(amountInputNotifierProvider.notifier)
          .setMembers(widget.members);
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

    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: AppColorStyles.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          '금액입력',
          style: KBODiaGothicTextStyle.medium(
            fontSize: 15,
            color: AppColorStyles.black,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColorStyles.white,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: const Color(0xFFD8D8D8),
            height: 1,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...state.members.map((member) => Padding(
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
                )),
            const SizedBox(height: 130),
            DutchpayBottomButton(
              text: '결제하기',
              enabled: state.isAllFilled,
              onPressed: () {
                final amounts = ref.read(amountInputNotifierProvider).amounts;
                final confirmMembers = widget.members
                    .map((m) => DutchpayConfirmMember(
                          nickname: m.nickname,
                          profileImageUrl: m.profileImageUrl,
                          amount: amounts[m.userId] ?? 0,
                        ))
                    .toList();
                final totalAmount =
                    confirmMembers.fold<int>(0, (sum, m) => sum + m.amount);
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
                    if (!context.mounted) return;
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
                        ),
                      ),
                      (route) => route.isFirst,
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
