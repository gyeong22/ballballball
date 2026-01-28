import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/companion_list/data_source/companion_repository_provider.dart';
import '../../../domain/companion_list/companion_list_entity.dart';
import '../state/companion_search_state.dart';

part 'companion_search_provider.g.dart';

/// 동행 검색 Notifier
@riverpod
class CompanionSearchNotifier extends _$CompanionSearchNotifier {
  static const _pageSize = 20;
  static const _maxRecentSearches = 10;

  String _currentQuery = '';

  // 메모리 내 최근 검색어 저장 (앱 재시작 시 초기화됨)
  // TODO: shared_preferences 추가 후 영구 저장으로 전환
  static final List<String> _recentSearches = [];

  @override
  CompanionSearchState build() {
    return CompanionSearchState.initial(recentSearches: _recentSearches);
  }

  /// 최근 검색어 저장
  void _saveRecentSearch(String query) {
    if (query.trim().isEmpty) return;

    // 중복 제거 후 맨 앞에 추가
    _recentSearches.remove(query);
    _recentSearches.insert(0, query);

    // 최대 개수 제한
    if (_recentSearches.length > _maxRecentSearches) {
      _recentSearches.removeRange(_maxRecentSearches, _recentSearches.length);
    }
  }

  /// 검색 실행
  Future<void> search(String query) async {
    final trimmedQuery = query.trim();
    if (trimmedQuery.isEmpty) {
      state = CompanionSearchState.initial(recentSearches: _recentSearches);
      return;
    }

    _currentQuery = trimmedQuery;
    state = const CompanionSearchState.searching();

    try {
      final repository = ref.read(companionRepositoryProvider);

      final results = await repository.getCompanions(
        page: 0,
        size: _pageSize,
        search: trimmedQuery,
      );

      // 최근 검색어 저장
      _saveRecentSearch(trimmedQuery);

      if (results.isEmpty) {
        state = CompanionSearchState.empty(
          query: trimmedQuery,
          recentSearches: _recentSearches,
        );
      } else {
        state = CompanionSearchState.loaded(
          query: trimmedQuery,
          results: results,
          hasMore: results.length >= _pageSize,
          currentPage: 0,
          recentSearches: _recentSearches,
        );
      }
    } catch (e) {
      state = CompanionSearchState.error(
        message: e.toString(),
        recentSearches: _recentSearches,
      );
    }
  }

  /// 더 불러오기 (페이지네이션)
  Future<void> loadMore() async {
    final loadedData = _getLoadedData();
    if (loadedData == null) return;

    final (query, results, hasMore, currentPage, isLoadingMore, recentSearches) =
        loadedData;

    if (!hasMore || isLoadingMore) return;

    state = CompanionSearchState.loaded(
      query: query,
      results: results,
      hasMore: hasMore,
      currentPage: currentPage,
      isLoadingMore: true,
      recentSearches: recentSearches,
    );

    try {
      final repository = ref.read(companionRepositoryProvider);
      final nextPage = currentPage + 1;

      final newResults = await repository.getCompanions(
        page: nextPage,
        size: _pageSize,
        search: query,
      );

      state = CompanionSearchState.loaded(
        query: query,
        results: [...results, ...newResults],
        hasMore: newResults.length >= _pageSize,
        currentPage: nextPage,
        recentSearches: _recentSearches,
      );
    } catch (_) {
      state = CompanionSearchState.loaded(
        query: query,
        results: results,
        hasMore: hasMore,
        currentPage: currentPage,
        recentSearches: _recentSearches,
      );
    }
  }

  /// 최근 검색어 삭제
  void removeRecentSearch(String query) {
    _recentSearches.remove(query);

    // 현재 상태 업데이트
    state = state.maybeMap(
      initial: (s) => s.copyWith(recentSearches: List.from(_recentSearches)),
      loaded: (s) => s.copyWith(recentSearches: List.from(_recentSearches)),
      empty: (s) => s.copyWith(recentSearches: List.from(_recentSearches)),
      error: (s) => s.copyWith(recentSearches: List.from(_recentSearches)),
      orElse: () => state,
    );
  }

  /// 최근 검색어 전체 삭제
  void clearRecentSearches() {
    _recentSearches.clear();

    // 현재 상태 업데이트
    state = state.maybeMap(
      initial: (s) => s.copyWith(recentSearches: []),
      loaded: (s) => s.copyWith(recentSearches: []),
      empty: (s) => s.copyWith(recentSearches: []),
      error: (s) => s.copyWith(recentSearches: []),
      orElse: () => state,
    );
  }

  /// 초기 상태로 리셋
  void reset() {
    _currentQuery = '';
    state = CompanionSearchState.initial(recentSearches: _recentSearches);
  }

  /// 현재 검색어
  String get currentQuery => _currentQuery;

  /// loaded 상태의 데이터 추출
  (String, List<CompanionEntity>, bool, int, bool, List<String>)?
      _getLoadedData() {
    return state.maybeWhen(
      loaded: (query, results, hasMore, currentPage, isLoadingMore,
              recentSearches) =>
          (query, results, hasMore, currentPage, isLoadingMore, recentSearches),
      orElse: () => null,
    );
  }
}
