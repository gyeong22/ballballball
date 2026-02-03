import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../../widgets/dutchpay_bottom_button.dart';
import '../../../widgets/dutchpay_member_tile.dart';
import '../amount/amount_input_screen.dart';
import 'member_select_provider.dart';

class MemberSelectScreen extends ConsumerWidget {
  final int companionId;

  const MemberSelectScreen({
    super.key,
    required this.companionId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(memberSelectNotifierProvider(companionId));

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, size: 28, color: AppColorStyles.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          '인원선택',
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
          // 헤더 영역
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            color: const Color(0xFFF5F5F5),
            child: Text(
              '결제할 동료들을\n확인해주세요',
              style: KBODiaGothicTextStyle.medium(
                fontSize: 20,
                color: AppColorStyles.black,
              ),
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
                  // 선택된 인원 수 표시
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
                            '${state.members.length}명 선택',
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
                        return DutchpayMemberTile(
                          nickname: member.nickname,
                          profileImageUrl: member.profileImageUrl,
                          trailing: MemberRemoveButton(
                            onPressed: () => ref
                                .read(memberSelectNotifierProvider(companionId).notifier)
                                .removeMember(member.userId),
                          ),
                        );
                      },
                    ),
                  ),
                  // 하단 버튼
                  SafeArea(
                    top: false,
                    child: DutchpayBottomButton(
                      text: '금액 입력하기',
                      enabled: state.members.isNotEmpty,
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => AmountInputScreen(
                              members: state.members,
                              companionId: companionId,
                            ),
                          ),
                        );
                      },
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
}
