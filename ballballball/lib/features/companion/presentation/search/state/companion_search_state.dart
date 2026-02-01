import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/companion_list/companion_list_entity.dart';

part 'companion_search_state.freezed.dart';

/// 동행 검색 화면 State
@freezed
class CompanionSearchState with _$CompanionSearchState {
  /// 초기 상태 (검색 전)
  const factory CompanionSearchState.initial({
    @Default([]) List<String> recentSearches,
  }) = _Initial;

  /// 검색 중
  const factory CompanionSearchState.searching() = _Searching;

  /// 검색 결과 로드 완료
  const factory CompanionSearchState.loaded({
    required String query,
    required List<CompanionEntity> results,
    required bool hasMore,
    required int currentPage,
    @Default(false) bool isLoadingMore,
    @Default([]) List<String> recentSearches,
  }) = _Loaded;

  /// 검색 결과 없음
  const factory CompanionSearchState.empty({
    required String query,
    @Default([]) List<String> recentSearches,
  }) = _Empty;

  /// 에러 발생
  const factory CompanionSearchState.error({
    required String message,
    @Default([]) List<String> recentSearches,
  }) = _Error;
}
