import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../main.dart';
import '../../../../shared/widgets/shuffle_recommendation_deck.dart';
import '../../../companion/domain/companion_list/companion_list_entity.dart';
import '../../../companion/presentation/companion_list/companion_recommendation_provider.dart';
import '../../../companion/presentation/companion_list/widgets/pick_big_card.dart';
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
            state.when(
              initial: () => const Center(child: CircularProgressIndicator()),
              loading: () => const Center(child: CircularProgressIndicator()),
              loaded: (recommendations, requestId) =>
                  _buildLoaded(context, ref, recommendations),
              empty: () => _buildEmpty(context),
              error: (message) => _buildError(context, ref, message),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoaded(
    BuildContext context,
    WidgetRef ref,
    List<CompanionEntity> recommendations,
  ) {
    return TripleShuffleCarousel<CompanionEntity>(
      items: recommendations,
      height: MediaQuery.of(context).size.height -
          MediaQuery.of(context).padding.top -
          MediaQuery.of(context).padding.bottom,
      autoSlideInterval: const Duration(seconds: 5),
      viewportFraction: 0.88,
      centerScale: 1.0,
      sideScale: 0.90,
      sideOpacity: 0.5,
      sideYOffset: 18,
      onCenterTap: (item) {
        ref
            .read(companionRecommendationNotifierProvider.notifier)
            .recordClick(item.id);
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => CompanionDetailScreen(companionId: item.id),
          ),
        );
      },
      itemBuilder: (context, item, isCenter) => PickBigCard(
        imageAsset: 'assets/images/ballball_bet_front.png',
        titleTop: '${item.nickname}님과 함께하는',
        titleBold: '볼볼이의 PICK!',
        routeText: item.title,
        descText: item.contentPreview,
        tags: item.tagNames.take(3).toList(),
        matchPercent: 95,
        onViewDetail: isCenter
            ? () {
                ref
                    .read(companionRecommendationNotifierProvider.notifier)
                    .recordClick(item.id);
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        CompanionDetailScreen(companionId: item.id),
                  ),
                );
              }
            : null,
        onViewOthers: isCenter ? () => _goToHome(context) : null,
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, size: 48, color: AppColorStyles.gray3),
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
            const SizedBox(height: 32),
            SizedBox(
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
          ],
        ),
      ),
    );
  }

  Widget _buildError(BuildContext context, WidgetRef ref, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline,
                size: 48, color: AppColorStyles.warning),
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
              onPressed: () => ref
                  .read(companionRecommendationNotifierProvider.notifier)
                  .refresh(),
              child: Text(
                '다시 시도',
                style: PretendardTextStyle.medium(
                  fontSize: 14,
                  color: AppColorStyles.primary100,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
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
