import 'package:flutter/material.dart';
import '../../../core/theme/app_color_styles.dart';
import '../../../core/theme/app_fonts.dart';

/// 정산목록 화면에서 개별 정산 항목을 표시하는 카드
///
/// 총 금액, 요청일, 오른쪽 화살표(>) 아이콘으로 구성.
/// 탭하면 상세내역 화면으로 이동.
class DutchpaySettlementCard extends StatelessWidget {
  final String amount;
  final String dateLabel;
  final VoidCallback? onTap;

  const DutchpaySettlementCard({
    super.key,
    required this.amount,
    required this.dateLabel,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: const BoxDecoration(
          color: AppColorStyles.white,
          border: Border(
            bottom: BorderSide(color: Color(0xFFD8D8D8), width: 1),
          ),
        ),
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
            const Icon(
              Icons.chevron_right,
              color: Color(0xFF151414),
              size: 24,
            ),
          ],
        ),
      ),
    );
  }
}
