import 'package:ballballball/features/companion/presentation/create/screen/companion_create_screen.dart';
import 'package:ballballball/features/companion/presentation/detail/screen/companion_detail_screen.dart';
import 'package:ballballball/features/companion/presentation/search/screen/companion_search_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/widgets/app_bar/category_search_app_bar.dart';
import '../../domain/companion_list/companion_category.dart';
import 'companion_list_provider.dart';
import 'companion_recommendation_provider.dart';
import 'widgets/companion_card.dart';
import 'widgets/companion_empty_view.dart';
import 'widgets/companion_loading_indicator.dart';
import 'widgets/companion_recommendation_section.dart';

/// 동행 목록 화면
class CompanionListScreen extends ConsumerStatefulWidget {
  const CompanionListScreen({super.key});

  @override
  ConsumerState<CompanionListScreen> createState() => _CompanionListScreenState();
}

class _CompanionListScreenState extends ConsumerState<CompanionListScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // 스크롤 리스너 추가 (무한 스크롤)
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  /// 스크롤 이벤트 처리 (무한 스크롤)
  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      // 스크롤이 끝에서 200px 전에 도달하면 다음 페이지 로드
      ref.read(companionListNotifierProvider.notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(companionListNotifierProvider);
    final notifier = ref.read(companionListNotifierProvider.notifier);

    return Scaffold(
      appBar: CategorySearchAppBar(
        title: '동행',
        categories: const ['같이가요', '같이사요', '같이봐요'],
        selectedCategory: _getCategoryDisplayName(notifier.selectedCategory),
        onCategorySelected: (category) {
          final companionCategory = _parseCategoryFromDisplayName(category);
          notifier.setCategory(companionCategory);
        },
        onSearchTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const CompanionSearchScreen(),
            ),
          );
        },
      ),
      body: state.when(
        initial: () => const SizedBox.shrink(),
        loading: () => const CompanionLoadingIndicator(),
        loaded: (companions, hasMore, currentPage, isLoadingMore) =>
            _buildList(companions, hasMore, isLoadingMore),
        error: (message) => _buildError(message),
        empty: () => const CompanionEmptyView(),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'companion_fab',
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const CompanionCreateScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  /// 목록 위젯
  Widget _buildList(
      List<dynamic> companions,
      bool hasMore,
      bool isLoadingMore,
      ) {
    return RefreshIndicator(
      onRefresh: () async {
        // 추천 목록과 일반 목록 동시 새로고침
        await Future.wait([
          ref.read(companionListNotifierProvider.notifier).refresh(),
          ref.read(companionRecommendationNotifierProvider.notifier).refresh(),
        ]);
      },
      child: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // 추천 동행 섹션
          const SliverToBoxAdapter(
            child: CompanionRecommendationSection(),
          ),
          // 일반 동행 목록
          SliverPadding(
            padding: const EdgeInsets.only(top: 8, bottom: 80),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  // 페이지네이션 로딩 표시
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
                childCount: companions.length + (hasMore ? 1 : 0),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 에러 위젯
  Widget _buildError(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 48,
            color: Colors.red,
          ),
          const SizedBox(height: 16),
          const Text(
            '오류가 발생했습니다',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: const TextStyle(fontSize: 14),
            textAlign: TextAlign.center,
          ),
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

  /// 카테고리 → 표시명 변환
  String? _getCategoryDisplayName(CompanionCategory? category) {
    if (category == null) return null;
    return category.displayName;
  }

  /// 표시명 → 카테고리 변환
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