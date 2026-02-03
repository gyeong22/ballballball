import 'package:flutter/material.dart';
import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';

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
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColorStyles.primary100,
            AppColorStyles.primary100.withValues(alpha: 0.85),
          ],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '총 결제금액',
                  style: PretendardTextStyle.medium(
                    fontSize: 13,
                    color: AppColorStyles.white.withValues(alpha: 0.8),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  amount,
                  style: KBODiaGothicTextStyle.bold(
                    fontSize: 28,
                    color: AppColorStyles.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  dateLabel,
                  style: PretendardTextStyle.regular(
                    fontSize: 12,
                    color: AppColorStyles.white.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null)
            Transform.translate(
              offset: const Offset(-20, 0),
              child: SizedBox(
                width: 120,
                height: 120,
                child: OverflowBox(
                  maxWidth: 160,
                  maxHeight: 160,
                  child: trailing!,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
