import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';

/// 처리 중 오버레이
class ProcessingOverlay extends StatelessWidget {
  final String message;

  const ProcessingOverlay({
    super.key,
    this.message = '텍스트 인식 중...',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColorStyles.black.withValues(alpha: 0.7),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(
              color: AppColorStyles.white,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              style: const TextStyle(
                color: AppColorStyles.white,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
