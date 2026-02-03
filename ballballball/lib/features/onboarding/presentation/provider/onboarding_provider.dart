import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/auth/auth_provider.dart';
import '../../data/data_source/onboarding_data_source_provider.dart';
import '../../data/mapper/onboarding_mapper.dart';
import '../../domain/entity/onboarding_entity.dart';
import 'onboarding_state.dart';

part 'onboarding_provider.g.dart';

/// 온보딩 설문 Notifier
@riverpod
class OnboardingSurveyNotifier extends _$OnboardingSurveyNotifier {
  @override
  OnboardingSurveyState build() {
    loadQuestions();
    return const OnboardingSurveyState.initial();
  }

  /// 질문 로드
  Future<void> loadQuestions() async {
    state = const OnboardingSurveyState.loading();

    try {
      final dataSource = ref.read(onboardingDataSourceProvider);
      final dtos = await dataSource.fetchQuestions();
      final questions = OnboardingMapper.toQuestionEntityList(dtos);

      if (questions.isEmpty) {
        state = const OnboardingSurveyState.completed();
        return;
      }

      state = OnboardingSurveyState.inProgress(
        questions: questions,
        currentIndex: 0,
        answers: {},
      );
    } catch (e) {
      state = OnboardingSurveyState.error(message: e.toString());
    }
  }

  /// 선택지 토글 (단일/복수 선택)
  void toggleOption(int optionId) {
    final currentState = state;
    if (currentState is! OnboardingSurveyInProgress) return;

    final question = currentState.questions[currentState.currentIndex];
    final questionId = question.questionId;
    final currentAnswers = Map<int, List<int>>.from(currentState.answers);
    final selectedOptions = List<int>.from(currentAnswers[questionId] ?? []);

    if (question.isSingleSelect) {
      // 단일 선택: 기존 선택 대체
      currentAnswers[questionId] = [optionId];
    } else {
      // 복수 선택: 토글
      if (selectedOptions.contains(optionId)) {
        selectedOptions.remove(optionId);
      } else {
        if (selectedOptions.length < question.maxSelect) {
          selectedOptions.add(optionId);
        }
      }
      currentAnswers[questionId] = selectedOptions;
    }

    state = currentState.copyWith(answers: currentAnswers);
  }

  /// 현재 질문에 선택된 옵션 ID 목록
  List<int> getSelectedOptions() {
    final currentState = state;
    if (currentState is! OnboardingSurveyInProgress) return [];

    final question = currentState.questions[currentState.currentIndex];
    return currentState.answers[question.questionId] ?? [];
  }

  /// 현재 질문에 답변이 있는지 확인
  bool hasAnswer() {
    return getSelectedOptions().isNotEmpty;
  }

  /// 다음 질문으로 이동 또는 제출
  Future<void> next() async {
    final currentState = state;
    if (currentState is! OnboardingSurveyInProgress) return;

    if (!hasAnswer()) return;

    final question = currentState.questions[currentState.currentIndex];
    final selectedOptions = getSelectedOptions();

    // 현재 답변 제출
    state = OnboardingSurveyState.submitting(
      questions: currentState.questions,
      currentIndex: currentState.currentIndex,
      answers: currentState.answers,
    );

    try {
      final dataSource = ref.read(onboardingDataSourceProvider);
      final result = await dataSource.submitAnswer(
        questionId: question.questionId,
        optionIds: selectedOptions,
      );

      // 설문 완료 체크
      if (result.companionSurveyCompleted) {
        // 토큰 갱신
        if (result.token != null) {
          await ref.read(authNotifierProvider.notifier).setTokens(
            accessToken: result.token!.accessToken,
            refreshToken: result.token!.refreshToken,
          );
        }
        state = const OnboardingSurveyState.completed();
        return;
      }

      // 다음 질문으로 이동
      final nextIndex = currentState.currentIndex + 1;
      if (nextIndex >= currentState.questions.length) {
        state = const OnboardingSurveyState.completed();
      } else {
        state = OnboardingSurveyState.inProgress(
          questions: currentState.questions,
          currentIndex: nextIndex,
          answers: currentState.answers,
        );
      }
    } catch (e) {
      debugPrint('답변 제출 실패: $e');
      // 에러 시 다시 진행 상태로 복구
      state = OnboardingSurveyState.inProgress(
        questions: currentState.questions,
        currentIndex: currentState.currentIndex,
        answers: currentState.answers,
      );
    }
  }

  /// 이전 질문으로 이동
  void previous() {
    final currentState = state;
    if (currentState is! OnboardingSurveyInProgress) return;

    if (currentState.currentIndex > 0) {
      state = currentState.copyWith(
        currentIndex: currentState.currentIndex - 1,
      );
    }
  }

  /// 현재 진행률 (0.0 ~ 1.0)
  double get progress {
    final currentState = state;
    if (currentState is OnboardingSurveyInProgress) {
      return (currentState.currentIndex + 1) / currentState.questions.length;
    }
    if (currentState is OnboardingSurveySubmitting) {
      return (currentState.currentIndex + 1) / currentState.questions.length;
    }
    return 0.0;
  }
}
