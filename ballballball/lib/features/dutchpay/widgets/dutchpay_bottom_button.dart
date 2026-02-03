import 'package:flutter/material.dart';
import '../../../core/theme/app_color_styles.dart';
import '../../../core/theme/app_fonts.dart';

/// 더치페이 화면 하단에 고정되는 액션 버튼
///
/// 인원선택, 금액입력 화면 등에서 하단 CTA 버튼으로 사용.
/// 화면 하단에 패딩과 함께 배치되는 파란색 둥근 버튼.
class DutchpayBottomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool enabled;

  const DutchpayBottomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 42, vertical: 16),
      child: SizedBox(
        width: double.infinity,
        height: 54,
        child: ElevatedButton(
          onPressed: (isLoading || !enabled) ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColorStyles.primary100,
            foregroundColor: AppColorStyles.white,
            disabledBackgroundColor: AppColorStyles.gray3,
            disabledForegroundColor: AppColorStyles.white,
            elevation: 0,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: isLoading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(AppColorStyles.white),
                  ),
                )
              : Text(
                  text,
                  style: KBODiaGothicTextStyle.medium(
                    fontSize: 16,
                    color: AppColorStyles.white,
                  ),
                ),
        ),
      ),
    );
  }
}
