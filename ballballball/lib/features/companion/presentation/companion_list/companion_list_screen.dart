import 'package:ballballball/features/companion/presentation/create/screen/companion_create_screen.dart';
import 'package:ballballball/features/companion/presentation/detail/screen/companion_detail_screen.dart';
import 'package:ballballball/features/companion/presentation/search/screen/companion_search_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../shared/widgets/shuffle_recommendation_deck.dart';
import '../../domain/companion_list/companion_category.dart';
import 'companion_list_provider.dart';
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
              ? kToolbarHeight + 12 + 40 + 72 // 탭 + 간격 + 카테고리 + 검색바
              : kToolbarHeight,                // 탭만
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

  // TODO: 실제 API 연결 시 목데이터 교체
  static final _mockPicks = [
    _PickData(
      imageAsset: 'assets/images/ballball_bet_front.png',
      titleTop: '야구러버님을 위한',
      titleBold: '볼볼이의 PICK!',
      routeText: '챔필 → 송정역',
      descText: '경기 끝나고 같이 안전하게 귀가해요!\n같은 방향 동행을 찾아봤어요.',
      tags: ['종료 후 15분', '3명 모집', '안전 귀가'],
      matchPercent: 98,
      companionId: 901,
    ),
    _PickData(
      imageAsset: 'assets/images/ballball_bet_front.png',
      titleTop: '직관러님을 위한',
      titleBold: '볼볼이의 PICK!',
      routeText: '잠실역 → 잠실종합운동장',
      descText: 'LG vs 두산 경기 같이 봐요!\n같은 팀 팬끼리 모여서 응원해요.',
      tags: ['같이봐요', '잠실', 'LG'],
      matchPercent: 92,
      companionId: 902,
    ),
    _PickData(
      imageAsset: 'assets/images/ballball_bet_front.png',
      titleTop: '굿즈러버님을 위한',
      titleBold: '볼볼이의 PICK!',
      routeText: '사직야구장 앞',
      descText: '시즌 한정 유니폼 공동구매!\n배송비 아끼고 같이 사요.',
      tags: ['공동구매', '유니폼', '사직'],
      matchPercent: 85,
      companionId: 903,
    ),
  ];

  Widget _buildRecommendationTab() {
    return TripleShuffleCarousel<_PickData>(
      items: _mockPicks,
      height: 580,
      autoSlideInterval: const Duration(seconds: 5),
      viewportFraction: 0.88,
      centerScale: 1.0,
      sideScale: 0.90,
      sideOpacity: 0.5,
      sideYOffset: 18,
      onCenterTap: (item) {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => CompanionDetailScreen(
              companionId: item.companionId,
            ),
          ),
        );
      },
      itemBuilder: (context, item, isCenter) => PickBigCard(
        imageAsset: item.imageAsset,
        titleTop: item.titleTop,
        titleBold: item.titleBold,
        routeText: item.routeText,
        descText: item.descText,
        tags: item.tags,
        matchPercent: item.matchPercent,
        onViewDetail: isCenter
            ? () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => CompanionDetailScreen(
                      companionId: item.companionId,
                    ),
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

/// AI 추천 카드 데이터
class _PickData {
  final String imageAsset;
  final String titleTop;
  final String titleBold;
  final String routeText;
  final String descText;
  final List<String> tags;
  final int matchPercent;
  final int companionId;

  const _PickData({
    required this.imageAsset,
    required this.titleTop,
    required this.titleBold,
    required this.routeText,
    required this.descText,
    required this.tags,
    required this.matchPercent,
    required this.companionId,
  });
}
