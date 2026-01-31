import 'package:flutter/material.dart';
import '../../../core/theme/app_color_styles.dart';
import '../../../core/theme/app_fonts.dart';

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
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            style: KBODiaGothicTextStyle.medium(
              fontSize: 20,
              color: AppColorStyles.black,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          DutchpayAddButton(onPressed: onAddPressed),
        ],
      ),
    );
  }
}

/// 정산목록에서 사용하는 + 추가 버튼
///
/// 둥근 사각형 회색 배경에 + 아이콘.
class DutchpayAddButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final double size;

  const DutchpayAddButton({
    super.key,
    this.onPressed,
    this.size = 78.75,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: const Color(0xFFEDEDED),
          borderRadius: BorderRadius.circular(7),
        ),
        child: const Icon(
          Icons.add,
          size: 40,
          color: Color(0xFF757575),
        ),
      ),
    );
  }
}
