import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_dto.freezed.dart';
part 'onboarding_dto.g.dart';

/// 온보딩 선택지 DTO
@freezed
class OnboardingOptionDto with _$OnboardingOptionDto {
  const factory OnboardingOptionDto({
    required int optionId,
    required String label,
    required String valueCode,
  }) = _OnboardingOptionDto;

  factory OnboardingOptionDto.fromJson(Map<String, dynamic> json) =>
      _$OnboardingOptionDtoFromJson(json);
}

/// 온보딩 질문 DTO
@freezed
class OnboardingQuestionDto with _$OnboardingQuestionDto {
  const factory OnboardingQuestionDto({
    required int questionId,
    required String code,
    required String title,
    required String answerType,
    required int maxSelect,
    required List<OnboardingOptionDto> options,
  }) = _OnboardingQuestionDto;

  factory OnboardingQuestionDto.fromJson(Map<String, dynamic> json) =>
      _$OnboardingQuestionDtoFromJson(json);
}

/// 온보딩 질문 목록 응답 DTO
@freezed
class OnboardingQuestionsResponseDto with _$OnboardingQuestionsResponseDto {
  const factory OnboardingQuestionsResponseDto({
    required List<OnboardingQuestionDto> questions,
  }) = _OnboardingQuestionsResponseDto;

  factory OnboardingQuestionsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$OnboardingQuestionsResponseDtoFromJson(json);
}

/// 온보딩 답변 제출 요청 DTO
@freezed
class OnboardingAnswerSubmitDto with _$OnboardingAnswerSubmitDto {
  const factory OnboardingAnswerSubmitDto({
    required int questionId,
    required List<int> optionIds,
  }) = _OnboardingAnswerSubmitDto;

  factory OnboardingAnswerSubmitDto.fromJson(Map<String, dynamic> json) =>
      _$OnboardingAnswerSubmitDtoFromJson(json);
}

/// 토큰 정보 DTO
@freezed
class TokenDto with _$TokenDto {
  const factory TokenDto({
    required String accessToken,
    required String refreshToken,
    required int userId,
    required String role,
  }) = _TokenDto;

  factory TokenDto.fromJson(Map<String, dynamic> json) =>
      _$TokenDtoFromJson(json);
}

/// 온보딩 답변 제출 응답 DTO
@freezed
class OnboardingSubmitResponseDto with _$OnboardingSubmitResponseDto {
  const factory OnboardingSubmitResponseDto({
    required bool companionSurveyCompleted,
    TokenDto? token,
  }) = _OnboardingSubmitResponseDto;

  factory OnboardingSubmitResponseDto.fromJson(Map<String, dynamic> json) =>
      _$OnboardingSubmitResponseDtoFromJson(json);
}
