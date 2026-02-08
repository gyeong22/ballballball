import 'package:flutter/material.dart';

import '../../../../../../core/theme/app_color_styles.dart';
import '../../../../../../core/theme/app_fonts.dart';
import '../../../../../dutchpay/widgets/dutchpay_bottom_button.dart';
import '../../../../../dutchpay/widgets/dutchpay_member_tile.dart';
import '../companion_evaluation_state.dart';
import 'rated_star_badge.dart';

class EvaluationMemberList extends StatelessWidget {
  final CompanionEvaluationState state;
  final void Function(EvaluationMember member, int? currentRating) onMemberTap;
  final VoidCallback onSubmit;

  const EvaluationMemberList({
    super.key,
    required this.state,
    required this.onMemberTap,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
          _ProgressBadge(
            ratedCount: state.ratings.length,
            totalCount: state.allMembers.length,
          ),
          Expanded(child: _MemberListView(state: state, onMemberTap: onMemberTap)),
          SafeArea(
            top: false,
            child: DutchpayBottomButton(
              text: '평가 완료',
              enabled: state.isAllRated,
              isLoading: state.isSubmitting,
              onPressed: onSubmit,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressBadge extends StatelessWidget {
  final int ratedCount;
  final int totalCount;

  const _ProgressBadge({required this.ratedCount, required this.totalCount});

  @override
  Widget build(BuildContext context) {
    return Padding(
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
              '$ratedCount/$totalCount명 평가 완료',
              style: PretendardTextStyle.medium(
                fontSize: 13,
                color: AppColorStyles.primary100,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MemberListView extends StatelessWidget {
  final CompanionEvaluationState state;
  final void Function(EvaluationMember member, int? currentRating) onMemberTap;

  const _MemberListView({required this.state, required this.onMemberTap});

  @override
  Widget build(BuildContext context) {
    if (state.allMembers.isEmpty) {
      return const Center(
        child: Text(
          '평가할 동행 멤버가 없습니다.',
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w400,
            fontSize: 14,
            color: Color(0xFF7F7F7F),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: state.allMembers.length,
      itemBuilder: (context, index) {
        final member = state.allMembers[index];
        final rating = state.ratingOf(member.userId);

        return DutchpayMemberTile(
          nickname: member.nickname,
          profileImageUrl: member.profileImageUrl,
          onTap: () => onMemberTap(member, rating),
          trailing: rating != null
              ? RatedStarBadge(rating: rating)
              : Text(
                  '평가하기',
                  style: PretendardTextStyle.medium(
                    fontSize: 14,
                    color: AppColorStyles.primary100,
                  ),
                ),
        );
      },
    );
  }
}
