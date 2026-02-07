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
      padding: const EdgeInsets.fromLTRB(42, 8, 42, 16),
      child: SizedBox(
        width: double.infinity,
        height: 54,
        child: OutlinedButton(
          onPressed: (isLoading || !enabled) ? null : onPressed,
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.transparent,
            foregroundColor: AppColorStyles.primary100,
            disabledForegroundColor: AppColorStyles.gray3,
            elevation: 0,
            side: BorderSide(
              color: enabled ? AppColorStyles.primary100 : AppColorStyles.gray3,
              width: 1.5,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: isLoading
              ? SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(AppColorStyles.primary100),
                  ),
                )
              : Text(
                  text,
                  style: KBODiaGothicTextStyle.medium(
                    fontSize: 16,
                    color: enabled ? AppColorStyles.primary100 : AppColorStyles.gray3,
                  ),
                ),
        ),
      ),
    );
  }
}
