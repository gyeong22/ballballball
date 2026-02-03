import '../dto/onboarding_dto.dart';

/// 온보딩 DataSource 인터페이스
abstract class OnboardingDataSource {
  /// 질문 목록 조회
  Future<List<OnboardingQuestionDto>> fetchQuestions();

  /// 답변 제출
  Future<OnboardingSubmitResponseDto> submitAnswer({
    required int questionId,
    required List<int> optionIds,
  });
}
