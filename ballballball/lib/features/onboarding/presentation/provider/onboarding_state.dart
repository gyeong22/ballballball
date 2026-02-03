import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entity/onboarding_entity.dart';

part 'onboarding_state.freezed.dart';

/// 온보딩 설문 상태
@freezed
class OnboardingSurveyState with _$OnboardingSurveyState {
  /// 초기 상태
  const factory OnboardingSurveyState.initial() = OnboardingSurveyInitial;

  /// 질문 로딩 중
  const factory OnboardingSurveyState.loading() = OnboardingSurveyLoading;

  /// 질문 로드 완료, 설문 진행 중
  const factory OnboardingSurveyState.inProgress({
    required List<OnboardingQuestion> questions,
    required int currentIndex,
    required Map<int, List<int>> answers, // questionId -> optionIds
  }) = OnboardingSurveyInProgress;

  /// 답변 제출 중
  const factory OnboardingSurveyState.submitting({
    required List<OnboardingQuestion> questions,
    required int currentIndex,
    required Map<int, List<int>> answers,
  }) = OnboardingSurveySubmitting;

  /// 설문 완료
  const factory OnboardingSurveyState.completed() = OnboardingSurveyCompleted;

  /// 에러 발생
  const factory OnboardingSurveyState.error({
    required String message,
  }) = OnboardingSurveyError;
}
