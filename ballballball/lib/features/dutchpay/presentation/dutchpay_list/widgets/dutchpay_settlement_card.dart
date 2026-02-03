import 'package:flutter/material.dart';
import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';

/// 정산목록 화면에서 개별 정산 항목을 표시하는 카드
///
/// 총 금액, 요청일, 오른쪽 화살표(>) 아이콘으로 구성.
/// 탭하면 상세내역 화면으로 이동.
class DutchpaySettlementCard extends StatelessWidget {
  final String amount;
  final String dateLabel;
  final String? statusLabel;
  final VoidCallback? onTap;

  const DutchpaySettlementCard({
    super.key,
    required this.amount,
    required this.dateLabel,
    this.statusLabel,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isCanceled = statusLabel == '취소됨';
    final isPaid = statusLabel == '정산완료';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColorStyles.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColorStyles.black.withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // 왼쪽 아이콘
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isCanceled
                    ? const Color(0xFFE0E0E0)
                    : isPaid
                        ? AppColorStyles.primary100.withValues(alpha: 0.15)
                        : AppColorStyles.primary100.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                isCanceled
                    ? Icons.cancel_outlined
                    : isPaid
                        ? Icons.check_circle_outline
                        : Icons.receipt_long_outlined,
                color: isCanceled
                    ? const Color(0xFF969696)
                    : AppColorStyles.primary100,
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            // 중앙 텍스트
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        amount,
                        style: KBODiaGothicTextStyle.medium(
                          fontSize: 18,
                          color: isCanceled
                              ? const Color(0xFF969696)
                              : const Color(0xFF151414),
                        ),
                      ),
                      if (statusLabel != null) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: isCanceled
                                ? const Color(0xFFE0E0E0)
                                : isPaid
                                    ? AppColorStyles.primary100
                                    : AppColorStyles.primary100.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            statusLabel!,
                            style: PretendardTextStyle.medium(
                              fontSize: 11,
                              color: isCanceled
                                  ? const Color(0xFF7D7D7D)
                                  : isPaid
                                      ? AppColorStyles.white
                                      : AppColorStyles.primary100,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    dateLabel,
                    style: PretendardTextStyle.regular(
                      fontSize: 13,
                      color: const Color(0xFF969696),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: Color(0xFFBDBDBD),
              size: 24,
            ),
          ],
        ),
      ),
    );
  }
}
