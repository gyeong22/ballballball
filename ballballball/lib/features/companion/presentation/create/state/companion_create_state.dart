import 'package:freezed_annotation/freezed_annotation.dart';

part 'companion_create_state.freezed.dart';

/// 동행 글 작성 화면 State (Union State)
@freezed
class CompanionCreateState with _$CompanionCreateState {
  /// 초기 상태 (입력 대기)
  const factory CompanionCreateState.initial() = _Initial;

  /// 제출 중
  const factory CompanionCreateState.submitting() = _Submitting;

  /// 작성 성공
  const factory CompanionCreateState.success({
    required int companionId,
  }) = _Success;

  /// 에러 발생
  const factory CompanionCreateState.error({
    required String message,
  }) = _Error;
}
