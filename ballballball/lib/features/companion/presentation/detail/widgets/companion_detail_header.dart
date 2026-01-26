// lib/features/companion/presentation/companion_detail/widgets/companion_detail_header.dart

import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../domain/detail/entity/companion_detail_entity.dart';


class CompanionDetailHeader extends StatelessWidget {
  final CompanionDetailEntity companion;

  const CompanionDetailHeader({
    super.key,
    required this.companion,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 제목
          Text(
            companion.title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          // 작성자 정보
          _buildUserInfo(),
          const SizedBox(height: 8),
          // 참여 인원
          Row(
            children: [
              const Icon(Icons.people_outline, size: 16, color: Colors.grey),
              const SizedBox(width: 4),
              Text(
                '참여 ${companion.participantsDisplay}',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(width: 12),
              _buildStatusBadge(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUserInfo() {
    return Row(
      children: [
        CircleAvatar(
          radius: 16,
          backgroundImage: NetworkImage(companion.profileImg),
          onBackgroundImageError: (_, __) {},
          child: const Icon(Icons.person, size: 16),
        ),
        const SizedBox(width: 8),
        Text(
          companion.username,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${companion.ageGroup} ${companion.gender}',
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildStatusBadge() {
    Color backgroundColor;
    String statusText;

    if (companion.isOpen) {
      backgroundColor = AppColorStyles.primary100;
      statusText = '모집중';
    } else if (companion.isFull) {
      backgroundColor = Colors.orange;
      statusText = '인원마감';
    } else {
      backgroundColor = AppColorStyles.gray2;
      statusText = '마감';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        statusText,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}