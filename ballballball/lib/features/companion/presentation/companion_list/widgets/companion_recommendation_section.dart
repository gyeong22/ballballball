import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../../domain/companion_list/companion_list_entity.dart';
import '../../detail/screen/companion_detail_screen.dart';
import '../companion_recommendation_provider.dart';

/// 추천 동행 섹션 위젯
class CompanionRecommendationSection extends ConsumerWidget {
  const CompanionRecommendationSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(companionRecommendationNotifierProvider);

    return state.when(
      initial: () => const SizedBox.shrink(),
      loading: () => _buildLoadingSection(),
      loaded: (recommendations, requestId) =>
          _buildSection(context, ref, recommendations),
      error: (message) => _buildErrorSection(message),
      empty: () => const SizedBox.shrink(),
    );
  }

  Widget _buildLoadingSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 12),
          SizedBox(
            height: 160,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 3,
              itemBuilder: (context, index) {
                return Container(
                  width: 280,
                  margin: EdgeInsets.only(
                    right: index < 2 ? 12 : 0,
                  ),
                  decoration: BoxDecoration(
                    color: AppColorStyles.gray3,
                    borderRadius: BorderRadius.circular(12),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context,
    WidgetRef ref,
    List<CompanionEntity> recommendations,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColorStyles.primary100.withAlpha(13),
        border: Border(
          bottom: BorderSide(
            color: AppColorStyles.gray3,
            width: 1,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 12),
          SizedBox(
            height: 160,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: recommendations.length,
              itemBuilder: (context, index) {
                final companion = recommendations[index];
                return _RecommendationCard(
                  companion: companion,
                  isLast: index == recommendations.length - 1,
                  onTap: () {
                    // 클릭 기록 API 호출
                    ref
                        .read(companionRecommendationNotifierProvider.notifier)
                        .recordClick(companion.id);
                    // 상세 화면으로 이동
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => CompanionDetailScreen(
                          companionId: companion.id,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Icon(
          Icons.auto_awesome,
          size: 20,
          color: AppColorStyles.primary100,
        ),
        const SizedBox(width: 6),
        Text(
          'AI 추천 동행',
          style: PretendardTextStyle.bold(
            fontSize: 16,
            color: AppColorStyles.black,
          ),
        ),
      ],
    );
  }

  Widget _buildErrorSection(String message) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.red.withAlpha(26),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.red.withAlpha(77)),
            ),
            child: Text(
              '추천을 불러오지 못했습니다\n$message',
              style: PretendardTextStyle.regular(
                fontSize: 13,
                color: Colors.red,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 추천 동행 카드
class _RecommendationCard extends StatelessWidget {
  final CompanionEntity companion;
  final bool isLast;
  final VoidCallback onTap;

  const _RecommendationCard({
    required this.companion,
    required this.isLast,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 280,
        margin: EdgeInsets.only(right: isLast ? 0 : 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColorStyles.primary100.withAlpha(77),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColorStyles.primary100.withAlpha(26),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 상단: 제목 + 상태 배지
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    companion.title,
                    style: PretendardTextStyle.bold(
                      fontSize: 15,
                      color: AppColorStyles.black,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                _buildStatusBadge(),
              ],
            ),
            const SizedBox(height: 8),
            // 내용 미리보기
            Expanded(
              child: Text(
                companion.contentPreview,
                style: PretendardTextStyle.regular(
                  fontSize: 13,
                  color: AppColorStyles.gray1,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            // 태그
            if (companion.tagNames.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                companion.tagNames.take(2).map((tag) => '#$tag').join(' '),
                style: PretendardTextStyle.regular(
                  fontSize: 12,
                  color: AppColorStyles.primary100,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            const SizedBox(height: 8),
            // 하단: 작성자 + 인원
            Row(
              children: [
                CircleAvatar(
                  radius: 10,
                  backgroundImage: NetworkImage(companion.profileImg),
                  onBackgroundImageError: (e, s) {},
                  child: const Icon(Icons.person, size: 10),
                ),
                const SizedBox(width: 6),
                Text(
                  companion.nickname,
                  style: PretendardTextStyle.regular(
                    fontSize: 12,
                    color: AppColorStyles.gray2,
                  ),
                ),
                const Spacer(),
                Icon(
                  Icons.people_outline,
                  size: 14,
                  color: AppColorStyles.gray2,
                ),
                const SizedBox(width: 4),
                Text(
                  companion.participantsDisplay,
                  style: PretendardTextStyle.regular(
                    fontSize: 12,
                    color: AppColorStyles.gray2,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge() {
    Color backgroundColor;
    Color textColor;

    if (companion.isOpen) {
      backgroundColor = AppColorStyles.primary100;
      textColor = AppColorStyles.white;
    } else if (companion.isFull) {
      backgroundColor = Colors.orange;
      textColor = AppColorStyles.white;
    } else {
      backgroundColor = AppColorStyles.gray2;
      textColor = AppColorStyles.white;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        companion.statusDisplayName,
        style: PretendardTextStyle.semiBold(
          fontSize: 10,
          color: textColor,
        ),
      ),
    );
  }
}
