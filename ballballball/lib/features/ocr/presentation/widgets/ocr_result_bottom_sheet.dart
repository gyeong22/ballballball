import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/app_color_styles.dart';

/// OCR 결과 바텀시트
class OcrResultBottomSheet extends StatelessWidget {
  final String recognizedText;
  final VoidCallback? onSubmit;
  final bool isSubmitting;

  const OcrResultBottomSheet({
    super.key,
    required this.recognizedText,
    this.onSubmit,
    this.isSubmitting = false,
  });

  /// 바텀시트 표시
  static Future<bool?> show(
    BuildContext context, {
    required String text,
    required VoidCallback onSubmit,
    bool isSubmitting = false,
  }) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      isDismissible: !isSubmitting,
      enableDrag: !isSubmitting,
      backgroundColor: Colors.transparent,
      builder: (context) => OcrResultBottomSheet(
        recognizedText: text,
        onSubmit: onSubmit,
        isSubmitting: isSubmitting,
      ),
    );
  }

  void _copyToClipboard(BuildContext context) {
    Clipboard.setData(ClipboardData(text: recognizedText));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('텍스트가 복사되었습니다'),
        backgroundColor: AppColorStyles.success,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.65,
      decoration: const BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // 핸들바
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColorStyles.gray3,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          // 헤더
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '인식 결과',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColorStyles.black,
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: isSubmitting ? null : () => _copyToClipboard(context),
                      icon: const Icon(Icons.copy, color: AppColorStyles.gray2),
                      tooltip: '복사',
                    ),
                    IconButton(
                      onPressed: isSubmitting ? null : () => Navigator.pop(context, false),
                      icon: const Icon(Icons.close, color: AppColorStyles.gray2),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          // 인식된 텍스트
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: SelectableText(
                recognizedText,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.6,
                  color: AppColorStyles.black,
                ),
              ),
            ),
          ),
          // 하단 버튼
          _buildBottomButtons(context),
        ],
      ),
    );
  }

  Widget _buildBottomButtons(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // 다시 촬영 버튼
            Expanded(
              child: OutlinedButton(
                onPressed: isSubmitting ? null : () => Navigator.pop(context, false),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(color: AppColorStyles.gray3),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  '다시 촬영',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColorStyles.gray1,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // 티켓 인증 버튼
            Expanded(
              flex: 2,
              child: ElevatedButton(
                onPressed: isSubmitting ? null : onSubmit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColorStyles.primary100,
                  disabledBackgroundColor: AppColorStyles.primary60,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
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
                    : const Text(
                        '티켓 인증하기',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColorStyles.white,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
