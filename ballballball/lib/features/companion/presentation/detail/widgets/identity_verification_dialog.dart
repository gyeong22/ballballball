import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';

/// 실명인증 필요 다이얼로그
class IdentityVerificationDialog extends StatelessWidget {
  final VoidCallback onVerify;
  final VoidCallback onCancel;

  const IdentityVerificationDialog({
    super.key,
    required this.onVerify,
    required this.onCancel,
  });

  /// 다이얼로그 표시
  static Future<bool?> show(BuildContext context) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => IdentityVerificationDialog(
        onVerify: () => Navigator.of(context).pop(true),
        onCancel: () => Navigator.of(context).pop(false),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 이미지 영역
            Image.asset(
              'assets/images/ballball_stop.png',
              width: 140,
              height: 140,
            ),
            const SizedBox(height: 20),

            // 제목
            const Text(
              '실명인증이 필요해요',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColorStyles.textPrimary,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 12),

            // 설명
            Text(
              '동행에 참여하기 위해서는\n실명인증이 필요해요',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: AppColorStyles.gray2,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 28),

            // 버튼들
            Column(
              children: [
                // 실명인증하러가기 버튼
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: onVerify,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColorStyles.primary100,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      '실명인증하러가기',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // 취소 버튼
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton(
                    onPressed: onCancel,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColorStyles.gray1,
                      side: BorderSide(color: AppColorStyles.gray4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      '취소',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
