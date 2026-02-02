import 'package:flutter/material.dart';

import '../../../core/theme/app_fonts.dart';

/// 정산완료 배너 위젯
class DutchpaySettledBanner extends StatelessWidget {
  final String dateLabel;

  const DutchpaySettledBanner({
    super.key,
    required this.dateLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10),
      color: const Color(0xFFE8E8E8),
      child: Center(
        child: Text(
          '정산완료 $dateLabel',
          style: PretendardTextStyle.medium(
            fontSize: 13,
            color: const Color(0xFF7D7D7D),
          ),
        ),
      ),
    );
  }
}
