import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';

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
            const SizedBox(height: 10),
            // 제목
            const Text(
              '잠깐!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColorStyles.textPrimary,
                letterSpacing: -0.5,
                fontFamily: AppFonts.kboDiaGothic,
              ),
            ),
            const SizedBox(height: 4),
            // 설명
            const Text(
              '동행에 참여하기 위해서는\n실명인증이 필요해요',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                color: AppColorStyles.textPrimary,
                fontWeight: FontWeight.w600,
                height: 1.5,
                fontFamily: AppFonts.kboDiaGothic,
              ),
            ),
            const SizedBox(height: 15),
            // 이미지 영역
            Image.asset(
              'assets/images/ballball_stop.png',
              width: 130,
              height: 130,
            ),
            const SizedBox(height: 20),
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
                        fontWeight: FontWeight.w500,
                        fontFamily: AppFonts.kboDiaGothic,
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
                        fontWeight: FontWeight.w500,
                        fontFamily: AppFonts.kboDiaGothic,
                        color: AppColorStyles.primary100
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
