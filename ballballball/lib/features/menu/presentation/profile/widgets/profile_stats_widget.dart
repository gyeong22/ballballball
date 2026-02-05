import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';

/// 프로필 스탯 위젯 (MY TEAM / 내 직관기록)
class ProfileStatsWidget extends StatelessWidget {
  final String? favoriteTeam;
  final int gameCount;

  const ProfileStatsWidget({
    super.key,
    this.favoriteTeam,
    required this.gameCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // MY TEAM
        Expanded(
          child: _StatCard(
            label: 'MY TEAM',
            value: favoriteTeam ?? '-',
          ),
        ),
        const SizedBox(width: 10),
        // 내 직관기록
        Expanded(
          child: _StatCard(
            label: '내 직관기록',
            value: '$gameCount회',
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;

  const _StatCard({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'KBO Dia Gothic',
              fontWeight: FontWeight.w500,
              fontSize: 15,
              color: AppColorStyles.black,
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              value,
              style: const TextStyle(
                fontFamily: 'KBO Dia Gothic',
                fontWeight: FontWeight.w500,
                fontSize: 15,
                color: AppColorStyles.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
