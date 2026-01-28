// lib/features/companion/presentation/companion_list/companion_list_state.dart

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/companion_list/companion_list_entity.dart';


part 'companion_list_state.freezed.dart';

/// 동행 목록 화면 State (Union State)
@freezed
class CompanionListState with _$CompanionListState {
  /// 초기 상태
  const factory CompanionListState.initial() = _Initial;

  /// 로딩 중 (첫 로드)
  const factory CompanionListState.loading() = _Loading;

  /// 데이터 로드 완료
  const factory CompanionListState.loaded({
    required List<CompanionEntity> companions,
    required bool hasMore,              // 더 불러올 데이터 있는지
    required int currentPage,           // 현재 페이지
    @Default(false) bool isLoadingMore, // 추가 로딩 중
  }) = _Loaded;

  /// 에러 발생
  const factory CompanionListState.error({
    required String message,
  }) = _Error;

  /// 빈 데이터
  const factory CompanionListState.empty() = _Empty;
}