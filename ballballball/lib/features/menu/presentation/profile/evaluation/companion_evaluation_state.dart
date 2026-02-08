import 'package:freezed_annotation/freezed_annotation.dart';

part 'companion_evaluation_state.freezed.dart';

/// 평가 대상 멤버 모델
@freezed
class EvaluationMember with _$EvaluationMember {
  const factory EvaluationMember({
    required int userId,
    required String nickname,
    String? profileImageUrl,
  }) = _EvaluationMember;
}

/// 동행 평가 화면 State
@freezed
class CompanionEvaluationState with _$CompanionEvaluationState {
  const factory CompanionEvaluationState({
    @Default([]) List<EvaluationMember> allMembers,
    @Default({}) Map<int, int> ratings,
    @Default(false) bool isSubmitting,
  }) = _CompanionEvaluationState;

  const CompanionEvaluationState._();

  /// 모든 멤버가 평가되었는지 여부
  bool get isAllRated =>
      allMembers.isNotEmpty &&
      allMembers.every((m) => ratings.containsKey(m.userId));

  /// 특정 멤버의 평가 점수 (미평가 시 null)
  int? ratingOf(int userId) => ratings[userId];
}
