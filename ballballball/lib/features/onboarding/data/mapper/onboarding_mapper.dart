import '../../domain/entity/onboarding_entity.dart';
import '../dto/onboarding_dto.dart';

/// 온보딩 DTO <-> Entity 매퍼
class OnboardingMapper {
  /// OnboardingOptionDto -> OnboardingOption
  static OnboardingOption toOptionEntity(OnboardingOptionDto dto) {
    return OnboardingOption(
      optionId: dto.optionId,
      label: dto.label,
      valueCode: dto.valueCode,
    );
  }

  /// OnboardingQuestionDto -> OnboardingQuestion
  static OnboardingQuestion toQuestionEntity(OnboardingQuestionDto dto) {
    return OnboardingQuestion(
      questionId: dto.questionId,
      code: dto.code,
      title: dto.title,
      answerType: dto.answerType.toUpperCase() == 'SINGLE'
          ? AnswerType.single
          : AnswerType.multi,
      maxSelect: dto.maxSelect,
      options: dto.options.map(toOptionEntity).toList(),
    );
  }

  /// List<OnboardingQuestionDto> -> List<OnboardingQuestion>
  static List<OnboardingQuestion> toQuestionEntityList(
      List<OnboardingQuestionDto> dtos) {
    return dtos.map(toQuestionEntity).toList();
  }

  /// OnboardingSubmitResponseDto -> OnboardingSubmitResult
  static OnboardingSubmitResult toSubmitResult(OnboardingSubmitResponseDto dto) {
    return OnboardingSubmitResult(
      companionSurveyCompleted: dto.companionSurveyCompleted,
      accessToken: dto.token?.accessToken,
      refreshToken: dto.token?.refreshToken,
    );
  }
}
