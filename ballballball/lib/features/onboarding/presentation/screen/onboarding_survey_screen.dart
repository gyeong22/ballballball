import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../domain/entity/onboarding_entity.dart';
import '../provider/onboarding_provider.dart';
import '../provider/onboarding_state.dart';
import 'onboarding_recommendation_screen.dart';

/// 온보딩 설문 화면
class OnboardingSurveyScreen extends ConsumerWidget {
  const OnboardingSurveyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(onboardingSurveyNotifierProvider);

    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColorStyles.black),
          onPressed: () {
            final notifier = ref.read(onboardingSurveyNotifierProvider.notifier);
            final currentState = ref.read(onboardingSurveyNotifierProvider);
            if (currentState is OnboardingSurveyInProgress &&
                currentState.currentIndex > 0) {
              notifier.previous();
            } else {
              Navigator.of(context).pop();
            }
          },
        ),
        title: Text(
          '성향 설문',
          style: PretendardTextStyle.semiBold(
            fontSize: 18,
            color: AppColorStyles.black,
          ),
        ),
        centerTitle: true,
      ),
      body: state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        inProgress: (questions, currentIndex, answers) => _SurveyContent(
          questions: questions,
          currentIndex: currentIndex,
          answers: answers,
        ),
        submitting: (questions, currentIndex, answers) => const _AnalyzingContent(),
        completed: () => _CompletedContent(
          onFinish: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (_) => const OnboardingRecommendationScreen(),
              ),
            );
          },
        ),
        error: (message) => _ErrorContent(
          message: message,
          onRetry: () {
            ref.read(onboardingSurveyNotifierProvider.notifier).loadQuestions();
          },
        ),
      ),
    );
  }
}

/// 설문 진행 중 콘텐츠
class _SurveyContent extends ConsumerWidget {
  final List<OnboardingQuestion> questions;
  final int currentIndex;
  final Map<int, List<int>> answers;
  final bool isSubmitting;

  const _SurveyContent({
    required this.questions,
    required this.currentIndex,
    required this.answers,
    this.isSubmitting = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final question = questions[currentIndex];
    final selectedOptions = answers[question.questionId] ?? [];
    final notifier = ref.read(onboardingSurveyNotifierProvider.notifier);

    return Column(
      children: [
        // 진행률 바
        _ProgressBar(
          current: currentIndex + 1,
          total: questions.length,
        ),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 질문 번호
                Text(
                  'Q${currentIndex + 1}',
                  style: PretendardTextStyle.bold(
                    fontSize: 14,
                    color: AppColorStyles.primary100,
                  ),
                ),
                const SizedBox(height: 8),

                // 질문 제목
                Text(
                  question.title,
                  style: PretendardTextStyle.bold(
                    fontSize: 24,
                    color: AppColorStyles.black,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),

                // 선택 안내
                Text(
                  question.isSingleSelect
                      ? '하나를 선택해주세요'
                      : '최대 ${question.maxSelect}개까지 선택 가능',
                  style: PretendardTextStyle.regular(
                    fontSize: 14,
                    color: AppColorStyles.gray2,
                  ),
                ),
                const SizedBox(height: 32),

                // 선택지 목록
                Expanded(
                  child: ListView.separated(
                    itemCount: question.options.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final option = question.options[index];
                      final isSelected = selectedOptions.contains(option.optionId);

                      return _OptionCard(
                        label: option.label,
                        isSelected: isSelected,
                        isDisabled: isSubmitting,
                        onTap: () {
                          if (!isSubmitting) {
                            notifier.toggleOption(option.optionId);
                          }
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),

        // 다음 버튼
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: selectedOptions.isEmpty || isSubmitting
                    ? null
                    : () => notifier.next(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColorStyles.primary100,
                  disabledBackgroundColor: AppColorStyles.gray4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: isSubmitting
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          color: AppColorStyles.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Text(
                        currentIndex < questions.length - 1 ? '다음' : '완료',
                        style: PretendardTextStyle.semiBold(
                          fontSize: 16,
                          color: AppColorStyles.white,
                        ),
                      ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// 진행률 바
class _ProgressBar extends StatelessWidget {
  final int current;
  final int total;

  const _ProgressBar({
    required this.current,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                '$current / $total',
                style: PretendardTextStyle.medium(
                  fontSize: 14,
                  color: AppColorStyles.gray2,
                ),
              ),
            ],
          ),
        ),
        LinearProgressIndicator(
          value: current / total,
          backgroundColor: AppColorStyles.gray4,
          valueColor: const AlwaysStoppedAnimation<Color>(
            AppColorStyles.primary100,
          ),
          minHeight: 4,
        ),
      ],
    );
  }
}

/// 선택지 카드
class _OptionCard extends StatelessWidget {
  final String label;
  final bool isSelected;
  final bool isDisabled;
  final VoidCallback onTap;

  const _OptionCard({
    required this.label,
    required this.isSelected,
    required this.isDisabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isDisabled ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColorStyles.primary100.withValues(alpha: 0.1)
              : AppColorStyles.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppColorStyles.primary100
                : AppColorStyles.gray4,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: PretendardTextStyle.medium(
                  fontSize: 16,
                  color: isSelected
                      ? AppColorStyles.primary100
                      : AppColorStyles.black,
                ),
              ),
            ),
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: AppColorStyles.primary100,
                size: 24,
              )
            else
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColorStyles.gray4,
                    width: 2,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// 성향 분석중 콘텐츠
class _AnalyzingContent extends StatelessWidget {
  const _AnalyzingContent();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Spacer(),
          // 분석중 애니메이션
          SizedBox(
            width: 120,
            height: 120,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 100,
                  height: 100,
                  child: CircularProgressIndicator(
                    strokeWidth: 4,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColorStyles.primary100,
                    ),
                  ),
                ),
                Icon(
                  Icons.psychology_outlined,
                  size: 48,
                  color: AppColorStyles.primary100,
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          Text(
            '성향 분석중...',
            style: PretendardTextStyle.bold(
              fontSize: 24,
              color: AppColorStyles.black,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '잠시만 기다려 주세요',
            style: PretendardTextStyle.regular(
              fontSize: 16,
              color: AppColorStyles.gray2,
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

/// 설문 완료 콘텐츠
class _CompletedContent extends StatelessWidget {
  final VoidCallback onFinish;

  const _CompletedContent({required this.onFinish});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Spacer(),
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: AppColorStyles.primary100.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_circle_outline,
                    size: 60,
                    color: AppColorStyles.primary100,
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  '분석 완료!',
                  style: PretendardTextStyle.bold(
                    fontSize: 28,
                    color: AppColorStyles.black,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '뽈뽈이가 추천하는\n동행을 만나볼까요?',
                  textAlign: TextAlign.center,
                  style: PretendardTextStyle.regular(
                    fontSize: 16,
                    color: AppColorStyles.gray2,
                    height: 1.5,
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: onFinish,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColorStyles.primary100,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  '추천 동행 보러가기',
                  style: PretendardTextStyle.semiBold(
                    fontSize: 16,
                    color: AppColorStyles.white,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// 에러 콘텐츠
class _ErrorContent extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorContent({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 48,
              color: AppColorStyles.warning,
            ),
            const SizedBox(height: 16),
            Text(
              '문제가 발생했습니다',
              style: PretendardTextStyle.semiBold(
                fontSize: 18,
                color: AppColorStyles.black,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: PretendardTextStyle.regular(
                fontSize: 14,
                color: AppColorStyles.gray2,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            TextButton(
              onPressed: onRetry,
              child: Text(
                '다시 시도',
                style: PretendardTextStyle.medium(
                  fontSize: 16,
                  color: AppColorStyles.primary100,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
