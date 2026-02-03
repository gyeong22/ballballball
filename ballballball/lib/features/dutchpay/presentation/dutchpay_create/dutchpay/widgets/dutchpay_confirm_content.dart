import 'package:flutter/material.dart';

import '../../../../../../core/theme/app_color_styles.dart';
import '../../../../../../core/theme/app_fonts.dart';
/// 정산 요청 확인 바텀시트의 내부 컨텐츠 위젯
class DutchpayConfirmContent extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Widget> memberRows;
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  const DutchpayConfirmContent({
    super.key,
    required this.title,
    required this.subtitle,
    required this.memberRows,
    required this.onCancel,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xFFD9D9D9),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          Text(title,
              style: KBODiaGothicTextStyle.medium(
                  fontSize: 20, color: AppColorStyles.black)),
          const SizedBox(height: 4),
          Text(subtitle,
              style: KBODiaGothicTextStyle.medium(
                  fontSize: 20, color: AppColorStyles.black)),
          const SizedBox(height: 24),
          ...memberRows,
          const SizedBox(height: 24),
          DutchpayDualButton(
            onCancel: onCancel,
            onConfirm: onConfirm,
          ),
          SizedBox(height: MediaQuery.of(context).padding.bottom + 8),
        ],
      ),
    );
  }
}

/// 취소 / 요청하기 두 버튼 Row
class DutchpayDualButton extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onConfirm;
  final String cancelText;
  final String confirmText;

  const DutchpayDualButton({
    super.key,
    required this.onCancel,
    required this.onConfirm,
    this.cancelText = '취소',
    this.confirmText = '요청하기',
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: SizedBox(
            height: 52,
            child: OutlinedButton(
              onPressed: onCancel,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFFD8D8D8)),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(cancelText,
                  style: KBODiaGothicTextStyle.medium(
                      fontSize: 15, color: AppColorStyles.black)),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 2,
          child: SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: onConfirm,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColorStyles.primary100,
                foregroundColor: AppColorStyles.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(confirmText,
                  style: KBODiaGothicTextStyle.medium(
                      fontSize: 15, color: AppColorStyles.white)),
            ),
          ),
        ),
      ],
    );
  }
}
