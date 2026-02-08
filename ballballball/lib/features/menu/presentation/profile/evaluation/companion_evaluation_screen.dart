import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../../../../shared/widgets/app_bar/custom_app_bar.dart';
import '../../../../dutchpay/widgets/dutchpay_back_button.dart';
import '../../../../dutchpay/widgets/dutchpay_bottom_button.dart';
import '../../../../dutchpay/widgets/dutchpay_member_tile.dart';
import '../../menu/menu_provider.dart';
import 'companion_evaluation_provider.dart';
import 'star_rating_dialog.dart';

/// 동행 평가 화면
///
/// 더치페이 인원선택 화면과 유사한 레이아웃.
/// 멤버를 탭하면 별점 다이얼로그가 표시됩니다.
class CompanionEvaluationScreen extends ConsumerWidget {
  final int companionId;

  const CompanionEvaluationScreen({
    super.key,
    required this.companionId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(companionEvaluationNotifierProvider(companionId));

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: CustomAppBar(
        leading: const DutchpayBackButton(),
        titleWidget: Text(
          '동행 평가',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColorStyles.textPrimary,
          ),
        ),
      ),
      body: Column(
        children: [
          // 헤더 영역
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            color: const Color(0xFFF5F5F5),
            child: Text(
              '동행 평가를\n진행해주세요',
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
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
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
                  // 평가 현황 뱃지
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColorStyles.primary100
                                .withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${state.ratings.length}/${state.allMembers.length}명 평가 완료',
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
                    child: state.allMembers.isEmpty
                        ? const Center(
                            child: Text(
                              '평가할 동행 멤버가 없습니다.',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Color(0xFF7F7F7F),
                              ),
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            itemCount: state.allMembers.length,
                            itemBuilder: (context, index) {
                              final member = state.allMembers[index];
                              final rating = state.ratingOf(member.userId);

                              return DutchpayMemberTile(
                                nickname: member.nickname,
                                profileImageUrl: member.profileImageUrl,
                                onTap: () => _onMemberTap(
                                    context, ref, member, rating),
                                trailing: rating != null
                                    ? _buildRatedBadge(rating)
                                    : Text(
                                        '평가하기',
                                        style: PretendardTextStyle.medium(
                                          fontSize: 14,
                                          color: AppColorStyles.primary100,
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
                      text: '평가 완료',
                      enabled: state.isAllRated,
                      isLoading: state.isSubmitting,
                      onPressed: () => _onSubmit(context, ref),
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

  Future<void> _onMemberTap(
    BuildContext context,
    WidgetRef ref,
    dynamic member,
    int? currentRating,
  ) async {
    final rating = await StarRatingDialog.show(
      context,
      nickname: member.nickname,
      profileImageUrl: member.profileImageUrl,
      initialRating: currentRating,
    );

    if (rating != null) {
      ref
          .read(companionEvaluationNotifierProvider(companionId).notifier)
          .rateMember(member.userId, rating);
    }
  }

  Future<void> _onSubmit(BuildContext context, WidgetRef ref) async {
    final success = await ref
        .read(companionEvaluationNotifierProvider(companionId).notifier)
        .submitEvaluations();

    if (!context.mounted) return;

    if (success) {
      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          content: Text(
            '동행평가가 완료되었습니다.',
            textAlign: TextAlign.center,
            style: PretendardTextStyle.medium(
              fontSize: 16,
              color: AppColorStyles.black,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                '확인',
                style: PretendardTextStyle.medium(
                  fontSize: 14,
                  color: AppColorStyles.primary100,
                ),
              ),
            ),
          ],
        ),
      );
      if (context.mounted) {
        ref.read(menuNotifierProvider.notifier).refresh();
        Navigator.of(context).pop();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('평가 제출에 실패했습니다. 다시 시도해주세요.')),
      );
    }
  }

  Widget _buildRatedBadge(int rating) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.star_rounded,
          size: 18,
          color: Color(0xFFFFD700),
        ),
        const SizedBox(width: 2),
        Text(
          '$rating',
          style: PretendardTextStyle.bold(
            fontSize: 14,
            color: const Color(0xFFFFD700),
          ),
        ),
      ],
    );
  }
}
