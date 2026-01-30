import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../domain/detail/entity/companion_detail_entity.dart';


class CompanionDetailContent extends StatelessWidget {
  final CompanionDetailEntity companion;
  final Widget actionButton;

  const CompanionDetailContent({
    super.key,
    required this.companion,
    required this.actionButton,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 작성자 정보
          _buildUserInfo(),
          const SizedBox(height: 8),

          /// 날짜 · 지난시간 · 상태
          Row(
            children: [
              Text(
                companion.dateTimeDisplay,
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
              const SizedBox(width: 8),
              Text(
                companion.timeAgoDisplay,
                style: TextStyle(fontSize: 13, color: Colors.grey[500]),
              ),
              const Spacer(),
              _buildStatusBadge(),
            ],
          ),

          const SizedBox(height: 16),



          /// 제목
          Text(
            companion.title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          /// 본문
          Text(
            companion.content,
            style: const TextStyle(fontSize: 16, height: 1.5),
          ),

          /// 태그
          if (companion.tagNames.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              companion.tagNames.map((e) => '#$e').join(' '),
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
          ],

          const SizedBox(height: 32),
          /// 참여 인원
          Row(
            children: [
              const Icon(Icons.people_outline, size: 16, color: Colors.grey),
              const SizedBox(width: 4),
              Text(
                '참여 ${companion.participantsDisplay}',
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
              const SizedBox(width: 120),
              Flexible(child: actionButton),
            ],
          ),





        ],
      ),
    );
  }

  /// 👤 작성자 정보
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
      backgroundColor = const Color(0xFFB8E5FF);
      statusText = '모집중';
    } else if (companion.isFull) {
      backgroundColor = Colors.orange;
      statusText = '인원마감';
    } else {
      backgroundColor = AppColorStyles.gray2;
      statusText = '마감';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        statusText,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
