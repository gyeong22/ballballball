/// 온보딩 선택지 엔티티
class OnboardingOption {
  final int optionId;
  final String label;
  final String valueCode;

  const OnboardingOption({
    required this.optionId,
    required this.label,
    required this.valueCode,
  });
}

/// 답변 타입
enum AnswerType {
  single,
  multi,
}

/// 온보딩 질문 엔티티
class OnboardingQuestion {
  final int questionId;
  final String code;
  final String title;
  final AnswerType answerType;
  final int maxSelect;
  final List<OnboardingOption> options;

  const OnboardingQuestion({
    required this.questionId,
    required this.code,
    required this.title,
    required this.answerType,
    required this.maxSelect,
    required this.options,
  });

  bool get isSingleSelect => answerType == AnswerType.single;
  bool get isMultiSelect => answerType == AnswerType.multi;
}

/// 온보딩 답변 제출 결과
class OnboardingSubmitResult {
  final bool companionSurveyCompleted;
  final String? accessToken;
  final String? refreshToken;

  const OnboardingSubmitResult({
    required this.companionSurveyCompleted,
    this.accessToken,
    this.refreshToken,
  });
}
