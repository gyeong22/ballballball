import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import 'onboarding_survey_screen.dart';

/// 온보딩 인트로 화면 - 첫 로그인 시 표시
class OnboardingIntroScreen extends StatelessWidget {
  final VoidCallback onSkip;
  final VoidCallback onSkipLater;

  const OnboardingIntroScreen({
    super.key,
    required this.onSkip,
    required this.onSkipLater,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorStyles.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // 닫기 버튼
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  onPressed: onSkipLater,
                  icon: const Icon(
                    Icons.close,
                    color: AppColorStyles.gray2,
                    size: 28,
                  ),
                ),
              ),

              const Spacer(flex: 2),

              // 아이콘
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: AppColorStyles.primary100.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.assignment_outlined,
                  size: 60,
                  color: AppColorStyles.primary100,
                ),
              ),

              const SizedBox(height: 40),

              // 타이틀
              Text(
                '뽈뽈뽈을 사용하기 전\n간단한 설문을 진행해주세요',
                textAlign: TextAlign.center,
                style: PretendardTextStyle.bold(
                  fontSize: 24,
                  color: AppColorStyles.black,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 16),

              // 설명
              Text(
                '나와 비슷한 성향의 동행을\n추천받을 수 있어요',
                textAlign: TextAlign.center,
                style: PretendardTextStyle.regular(
                  fontSize: 16,
                  color: AppColorStyles.gray2,
                  height: 1.5,
                ),
              ),

              const Spacer(flex: 3),

              // 설문 진행하기 버튼
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () => _onStartSurvey(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColorStyles.primary100,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    '설문 진행하기',
                    style: PretendardTextStyle.semiBold(
                      fontSize: 16,
                      color: AppColorStyles.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // 나중에 하기 버튼
              SizedBox(
                width: double.infinity,
                height: 56,
                child: TextButton(
                  onPressed: onSkipLater,
                  style: TextButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    '나중에 하기',
                    style: PretendardTextStyle.medium(
                      fontSize: 16,
                      color: AppColorStyles.gray2,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _onStartSurvey(BuildContext context) async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (context) => const OnboardingSurveyScreen(),
      ),
    );

    // 설문 완료 시 스킵과 동일하게 처리 (홈으로 이동)
    if (result == true) {
      onSkip();
    }
  }
}
