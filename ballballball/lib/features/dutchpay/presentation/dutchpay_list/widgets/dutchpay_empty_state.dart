import 'package:flutter/material.dart';
import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';

/// 더치페이 목록이 비어있을 때 표시되는 빈 상태 위젯
///
/// 메시지와 + 버튼으로 구성. 정산목록 화면에서 사용.
class DutchpayEmptyState extends StatelessWidget {
  final String message;
  final VoidCallback? onAddPressed;

  const DutchpayEmptyState({
    super.key,
    required this.message,
    this.onAddPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          message,
          style: KBODiaGothicTextStyle.medium(
            fontSize: 20,
            color: AppColorStyles.black,
          ),
          textAlign: TextAlign.center,
        ),
        if (onAddPressed != null) ...[
          const SizedBox(height: 24),
          DutchpayAddButton(onPressed: onAddPressed),
        ],
      ],
    );
  }
}

/// 정산목록에서 사용하는 + 추가 버튼
///
/// 둥근 사각형 회색 배경에 + 아이콘.
class DutchpayAddButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const DutchpayAddButton({
    super.key,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColorStyles.primary100,
        foregroundColor: AppColorStyles.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 0,
      ),
      child: Text(
        '더치페이하기',
        style: PretendardTextStyle.medium(
          fontSize: 14,
          color: AppColorStyles.white,
        ),
      ),
    );
  }
}
