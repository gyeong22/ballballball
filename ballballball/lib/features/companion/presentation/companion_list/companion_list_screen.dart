import 'package:ballballball/features/companion/presentation/create/screen/companion_create_screen.dart';
import 'package:ballballball/features/companion/presentation/detail/screen/companion_detail_screen.dart';
import 'package:ballballball/features/companion/presentation/search/screen/companion_search_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../shared/widgets/shuffle_recommendation_deck.dart';
import '../../domain/companion_list/companion_category.dart';
import '../../domain/companion_list/companion_list_entity.dart';
import 'companion_list_provider.dart';
import 'companion_recommendation_provider.dart';
import 'widgets/companion_card.dart';
import 'widgets/companion_empty_view.dart';
import 'widgets/companion_loading_indicator.dart';
import 'widgets/pick_big_card.dart';

/// 동행 목록 화면
class CompanionListScreen extends ConsumerStatefulWidget {
  const CompanionListScreen({super.key});

  @override
  ConsumerState<CompanionListScreen> createState() => _CompanionListScreenState();
}

class _CompanionListScreenState extends ConsumerState<CompanionListScreen> {
  final ScrollController _scrollController = ScrollController();
  int _selectedTab = 0; // 0: 동행, 1: AI 추천동행

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_selectedTab != 0) return;
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(companionListNotifierProvider.notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(companionListNotifierProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(
          _selectedTab == 0
              ? kToolbarHeight + 12 + 40 + 72
              : kToolbarHeight,
        ),
        child: Container(
          color: Colors.white,
          child: SafeArea(
            bottom: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 탭 선택 영역
                SizedBox(
                  height: kToolbarHeight,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        _buildTab('동행', 0),
                        const SizedBox(width: 20),
                        _buildTab('AI 추천동행', 1),
                        const Spacer(),
                      ],
                    ),
                  ),
                ),

                // 동행 탭일 때만 카테고리 + 검색바 표시
                if (_selectedTab == 0) ...[
                  const SizedBox(height: 12),
                  // 카테고리 칩
                  SizedBox(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: ['같이가요', '같이사요', '같이봐요'].map((category) {
                        final isSelected = category ==
                            _getCategoryDisplayName(notifier.selectedCategory);
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: GestureDetector(
                            onTap: () {
                              final c = _parseCategoryFromDisplayName(category);
                              notifier.setCategory(c);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 10),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColorStyles.primary100
                                    : AppColorStyles.primary20,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Center(
                                child: Text(
                                  category,
                                  style: PretendardTextStyle.semiBold(
                                    fontSize: 15,
                                    color: isSelected
                                        ? AppColorStyles.white
                                        : AppColorStyles.primary100,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  // 검색바
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const CompanionSearchScreen(),
                          ),
                        );
                      },
                      child: Container(
                        height: 46,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColorStyles.gray5.withAlpha(200),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.search,
                                color: AppColorStyles.gray2, size: 22),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                '키워드를 입력해주세요',
                                style: PretendardTextStyle.regular(
                                  fontSize: 15,
                                  color: AppColorStyles.gray2,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      body: _selectedTab == 0 ? _buildCompanionTab() : _buildRecommendationTab(),
      floatingActionButton: _selectedTab == 0
          ? Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [Color(0xFFBFE6FF), Color(0xFFE9D9FF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFBFE6FF).withAlpha(100),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: FloatingActionButton(
                heroTag: 'companion_fab',
                backgroundColor: Colors.transparent,
                elevation: 0,
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const CompanionCreateScreen(),
                    ),
                  );
                },
                child: const Icon(Icons.edit_outlined, color: Colors.white, size: 20),
              ),
            )
          : null,
    );
  }

  /// 탭 버튼
  Widget _buildTab(String label, int index) {
    final isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () {
        if (_selectedTab != index) {
          setState(() => _selectedTab = index);
        }
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: PretendardTextStyle.bold(
              fontSize: 20,
              color: isSelected ? AppColorStyles.black : AppColorStyles.gray3,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            height: 3,
            width: label.length * 10.0,
            decoration: BoxDecoration(
              color: isSelected ? AppColorStyles.primary100 : Colors.transparent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }

  // ── 동행 탭 ──

  Widget _buildCompanionTab() {
    final state = ref.watch(companionListNotifierProvider);
    return state.when(
      initial: () => const SizedBox.shrink(),
      loading: () => const CompanionLoadingIndicator(),
      loaded: (companions, hasMore, currentPage, isLoadingMore) =>
          _buildList(companions, hasMore, isLoadingMore),
      error: (message) => _buildError(message),
      empty: () => const CompanionEmptyView(),
    );
  }

  Widget _buildList(
    List<dynamic> companions,
    bool hasMore,
    bool isLoadingMore,
  ) {
    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(companionListNotifierProvider.notifier).refresh();
      },
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.only(top: 8, bottom: 80),
        itemCount: companions.length + (hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= companions.length) {
            return const CompanionLoadingIndicator();
          }
          final companion = companions[index];
          return CompanionCard(
            companion: companion,
            onTap: () {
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
    );
  }

  Widget _buildError(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 16),
          const Text(
            '오류가 발생했습니다',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(message,
              style: const TextStyle(fontSize: 14),
              textAlign: TextAlign.center),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              ref.read(companionListNotifierProvider.notifier).loadCompanions();
            },
            child: const Text('다시 시도'),
          ),
        ],
      ),
    );
  }

  // ── AI 추천동행 탭 ──

  Widget _buildRecommendationTab() {
    final state = ref.watch(companionRecommendationNotifierProvider);

    return state.when(
      initial: () => const Center(
        child: CircularProgressIndicator(color: AppColorStyles.primary100),
      ),
      loading: () => const Center(
        child: CircularProgressIndicator(color: AppColorStyles.primary100),
      ),
      loaded: (recommendations, requestId) =>
          _buildRecommendationCarousel(recommendations),
      empty: () => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: AppColorStyles.gray3),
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
              '동행 탭에서 다양한 동행을 찾아보세요',
              style: PretendardTextStyle.regular(
                fontSize: 14,
                color: AppColorStyles.gray3,
              ),
            ),
            const SizedBox(height: 24),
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
          ],
        ),
      ),
      error: (message) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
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
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendationCarousel(List<CompanionEntity> recommendations) {
    return TripleShuffleCarousel<CompanionEntity>(
      items: recommendations,
      height: 580,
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
        onViewOthers: isCenter
            ? () => setState(() => _selectedTab = 0)
            : null,
      ),
    );
  }

  // ── 카테고리 변환 ──

  String? _getCategoryDisplayName(CompanionCategory? category) {
    if (category == null) return null;
    return category.displayName;
  }

  CompanionCategory? _parseCategoryFromDisplayName(String displayName) {
    switch (displayName) {
      case '같이가요':
        return CompanionCategory.move;
      case '같이봐요':
        return CompanionCategory.watch;
      case '같이사요':
        return CompanionCategory.buy;
      default:
        return null;
    }
  }
}
