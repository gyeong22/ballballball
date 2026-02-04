import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';

/// 동행온도 위젯 (온도 + 프로그레스 바)
class CompanionTemperatureWidget extends StatelessWidget {
  final double temperature;
  final double minTemp;
  final double maxTemp;

  const CompanionTemperatureWidget({
    super.key,
    required this.temperature,
    this.minTemp = 0,
    this.maxTemp = 100,
  });

  @override
  Widget build(BuildContext context) {
    // 온도에 따른 프로그레스 비율 계산 (36.5도 기준)
    final progress = ((temperature - minTemp) / (maxTemp - minTemp)).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '동행온도',
          style: TextStyle(
            fontFamily: 'KBO Dia Gothic',
            fontWeight: FontWeight.w500,
            fontSize: 15,
            color: AppColorStyles.black,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '${temperature.toStringAsFixed(1)}℃',
          style: const TextStyle(
            fontFamily: 'Pretendard',
            fontWeight: FontWeight.w700,
            fontSize: 20,
            color: Color(0xFFFF8D28),
          ),
        ),
        const SizedBox(height: 8),
        // 프로그레스 바
        SizedBox(
          height: 10,
          child: Stack(
            children: [
              // 배경 바
              Container(
                width: double.infinity,
                height: 10,
                decoration: BoxDecoration(
                  color: const Color(0xFFEEEEEE),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              // 진행 바
              FractionallySizedBox(
                widthFactor: progress,
                child: Container(
                  height: 10,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF8D28),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
