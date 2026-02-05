import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../main.dart';
import '../../../companion/domain/companion_list/companion_list_entity.dart';
import '../../../companion/presentation/companion_list/companion_recommendation_provider.dart';
import '../../../companion/presentation/detail/screen/companion_detail_screen.dart';

/// 온보딩 추천 동행 화면
class OnboardingRecommendationScreen extends ConsumerWidget {
  const OnboardingRecommendationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(companionRecommendationNotifierProvider);

    return Scaffold(
      backgroundColor: AppColorStyles.white,
      body: SafeArea(
        child: Stack(
          children: [
            // 닫기 버튼
            Positioned(
              top: 16,
              right: 16,
              child: IconButton(
                onPressed: () => _goToHome(context),
                icon: const Icon(
                  Icons.close,
                  color: AppColorStyles.gray2,
                  size: 28,
                ),
              ),
            ),

            // 메인 콘텐츠
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const SizedBox(height: 60),

                  // 타이틀
                  Text(
                    '뽈뽈이가 추천하는 동행이에요!',
                    textAlign: TextAlign.center,
                    style: PretendardTextStyle.bold(
                      fontSize: 24,
                      color: AppColorStyles.black,
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    '나와 비슷한 성향의 동행을 찾았어요',
                    textAlign: TextAlign.center,
                    style: PretendardTextStyle.regular(
                      fontSize: 16,
                      color: AppColorStyles.gray2,
                    ),
                  ),

                  const Spacer(),

                  // 추천 동행 카드 (상태에 따라)
                  state.when(
                    initial: () => const _LoadingCard(),
                    loading: () => const _LoadingCard(),
                    loaded: (recommendations, requestId) => _RecommendationCard(
                      companion: recommendations.first,
                      onTap: () {
                        ref
                            .read(companionRecommendationNotifierProvider.notifier)
                            .recordClick(recommendations.first.id);
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => CompanionDetailScreen(
                              companionId: recommendations.first.id,
                            ),
                          ),
                        );
                      },
                    ),
                    empty: () => const _EmptyCard(),
                    error: (message) => _ErrorCard(
                      message: message,
                      onRetry: () {
                        ref
                            .read(companionRecommendationNotifierProvider.notifier)
                            .refresh();
                      },
                    ),
                  ),

                  const Spacer(),

                  // 지금 보러가기 버튼
                  state.maybeWhen(
                    loaded: (recommendations, requestId) => SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {
                          ref
                              .read(companionRecommendationNotifierProvider.notifier)
                              .recordClick(recommendations.first.id);
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (_) => CompanionDetailScreen(
                                companionId: recommendations.first.id,
                              ),
                            ),
                            (route) => false,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColorStyles.primary100,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          '지금 보러가기',
                          style: PretendardTextStyle.semiBold(
                            fontSize: 16,
                            color: AppColorStyles.white,
                          ),
                        ),
                      ),
                    ),
                    orElse: () => SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () => _goToHome(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColorStyles.primary100,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          '홈으로 가기',
                          style: PretendardTextStyle.semiBold(
                            fontSize: 16,
                            color: AppColorStyles.white,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // 다른 동행 보러가기 버튼
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: TextButton(
                      onPressed: () => _goToHome(context),
                      style: TextButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        '다른 동행 보러가기',
                        style: PretendardTextStyle.medium(
                          fontSize: 16,
                          color: AppColorStyles.gray2,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _goToHome(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MyApp()),
      (route) => false,
    );
  }
}

/// 로딩 카드
class _LoadingCard extends StatelessWidget {
  const _LoadingCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColorStyles.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: AppColorStyles.gray4,
          width: 1,
        ),
      ),
      child: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}

/// 빈 상태 카드
class _EmptyCard extends StatelessWidget {
  const _EmptyCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColorStyles.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: AppColorStyles.gray4,
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.search_off,
            size: 48,
            color: AppColorStyles.gray3,
          ),
          const SizedBox(height: 16),
          Text(
            '추천할 동행이 없어요',
            style: PretendardTextStyle.semiBold(
              fontSize: 16,
              color: AppColorStyles.gray2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '홈에서 다양한 동행을 찾아보세요',
            style: PretendardTextStyle.regular(
              fontSize: 14,
              color: AppColorStyles.gray3,
            ),
          ),
        ],
      ),
    );
  }
}

/// 에러 카드
class _ErrorCard extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorCard({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColorStyles.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: AppColorStyles.gray4,
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.error_outline,
            size: 48,
            color: AppColorStyles.warning,
          ),
          const SizedBox(height: 16),
          Text(
            '추천 동행을 불러오지 못했어요',
            style: PretendardTextStyle.semiBold(
              fontSize: 16,
              color: AppColorStyles.gray2,
            ),
          ),
          const SizedBox(height: 16),
          TextButton(
            onPressed: onRetry,
            child: Text(
              '다시 시도',
              style: PretendardTextStyle.medium(
                fontSize: 14,
                color: AppColorStyles.primary100,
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
  final VoidCallback? onTap;

  const _RecommendationCard({
    required this.companion,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColorStyles.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColorStyles.black.withValues(alpha: 0.08),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: AppColorStyles.gray4,
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 상단 정보
            Row(
              children: [
                // 프로필 이미지
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColorStyles.primary100.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                    image: companion.profileImg.isNotEmpty
                        ? DecorationImage(
                            image: NetworkImage(companion.profileImg),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: companion.profileImg.isEmpty
                      ? const Icon(
                          Icons.person,
                          color: AppColorStyles.primary100,
                          size: 32,
                        )
                      : null,
                ),
                const SizedBox(width: 16),
                // 닉네임 및 정보
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        companion.nickname,
                        style: PretendardTextStyle.semiBold(
                          fontSize: 18,
                          color: AppColorStyles.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${companion.ageRange} · ${companion.gender}',
                        style: PretendardTextStyle.regular(
                          fontSize: 14,
                          color: AppColorStyles.gray2,
                        ),
                      ),
                    ],
                  ),
                ),
                // 인원 표시
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColorStyles.primary100.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    companion.participantsDisplay,
                    style: PretendardTextStyle.semiBold(
                      fontSize: 14,
                      color: AppColorStyles.primary100,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 구분선
            Container(
              height: 1,
              color: AppColorStyles.gray4,
            ),

            const SizedBox(height: 20),

            // 동행 제목
            Text(
              companion.title,
              style: PretendardTextStyle.semiBold(
                fontSize: 16,
                color: AppColorStyles.black,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 8),

            // 동행 내용
            Text(
              companion.contentPreview,
              style: PretendardTextStyle.regular(
                fontSize: 14,
                color: AppColorStyles.gray2,
                height: 1.5,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 16),

            // 태그
            if (companion.tagNames.isNotEmpty)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: companion.tagNames.take(3).map((tag) {
                  return _buildTag(tag);
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColorStyles.gray5,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        '#$label',
        style: PretendardTextStyle.medium(
          fontSize: 12,
          color: AppColorStyles.gray1,
        ),
      ),
    );
  }
}
