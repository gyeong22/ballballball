import 'package:flutter/material.dart';
import '../../../core/theme/app_color_styles.dart';
import '../../../core/theme/app_fonts.dart';

/// 더치페이 상세내역 상단의 총 금액 + 요청일 헤더
///
/// 상세내역, 정산목록 카드에서 총 금액과 날짜를 표시할 때 사용.
class DutchpayAmountHeader extends StatelessWidget {
  final String amount;
  final String dateLabel;
  final Widget? trailing;

  const DutchpayAmountHeader({
    super.key,
    required this.amount,
    required this.dateLabel,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColorStyles.white,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  amount,
                  style: KBODiaGothicTextStyle.medium(
                    fontSize: 20,
                    color: const Color(0xFF151414),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  dateLabel,
                  style: KBODiaGothicTextStyle.medium(
                    fontSize: 13,
                    color: const Color(0xFF969696),
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
