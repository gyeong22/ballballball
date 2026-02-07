import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/companion_list/data_source/companion_repository_provider.dart';
import '../../domain/companion_list/companion_category.dart';
import 'companion_list_state.dart';

part 'companion_list_provider.g.dart';

/// 동행 목록 Notifier
@riverpod
class CompanionListNotifier extends _$CompanionListNotifier {
  static const _pageSize = 20;

  // 현재 선택된 카테고리
  CompanionCategory? _selectedCategory =CompanionCategory.move;

  @override
  CompanionListState build() {
    // 자동 로드
    loadCompanions();
    return const CompanionListState.initial();
  }

  /// 동행 목록 로드 (첫 페이지)
  Future<void> loadCompanions() async {
    state = const CompanionListState.loading();

    try {
      final repository = ref.read(companionRepositoryProvider);

      final companions = await repository.getCompanions(
        page: 0,
        size: _pageSize,
        category: _selectedCategory,
      );

      if (companions.isEmpty) {
        state = const CompanionListState.empty();
      } else {
        state = CompanionListState.loaded(
          companions: companions,
          hasMore: companions.length >= _pageSize,
          currentPage: 0,
        );
      }
    } catch (e) {
      state = CompanionListState.error(message: e.toString());
    }
  }

  /// 다음 페이지 로드 (무한 스크롤)
  Future<void> loadMore() async {
    state.maybeWhen(
      loaded: (companions, hasMore, currentPage, isLoadingMore) async {
        if (!hasMore || isLoadingMore) return;

        state = CompanionListState.loaded(
          companions: companions,
          hasMore: hasMore,
          currentPage: currentPage,
          isLoadingMore: true,
        );

        try {
          final repository = ref.read(companionRepositoryProvider);
          final nextPage = currentPage + 1;

          final newCompanions = await repository.getCompanions(
            page: nextPage,
            size: _pageSize,
            category: _selectedCategory,
          );

          // 기존 ID 목록
          final existingIds = companions.map((c) => c.id).toSet();

          // 중복 제거된 새 항목만 필터링
          final uniqueNewCompanions = newCompanions
              .where((c) => !existingIds.contains(c.id))
              .toList();

          // 새 항목이 없으면 더 이상 로드할 데이터 없음
          final hasMoreData = uniqueNewCompanions.isNotEmpty &&
              newCompanions.length >= _pageSize;

          state = CompanionListState.loaded(
            companions: [...companions, ...uniqueNewCompanions],
            currentPage: nextPage,
            hasMore: hasMoreData,
            isLoadingMore: false,
          );
        } catch (_) {
          state = CompanionListState.loaded(
            companions: companions,
            hasMore: hasMore,
            currentPage: currentPage,
            isLoadingMore: false,
          );
        }
      },
      orElse: () {},
    );
  }
  /// 새로고침 (Pull-to-Refresh)
  Future<void> refresh() async {
    await loadCompanions();
  }

  /// 카테고리 변경
  void setCategory(CompanionCategory? category) {
    _selectedCategory = category;
    loadCompanions(); // 자동 새로고침
  }

  /// 현재 선택된 카테고리 반환
  CompanionCategory? get selectedCategory => _selectedCategory;


}