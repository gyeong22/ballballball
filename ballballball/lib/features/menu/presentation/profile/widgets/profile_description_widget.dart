import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';

/// 자기소개 위젯
class ProfileDescriptionWidget extends StatelessWidget {
  final String? description;

  const ProfileDescriptionWidget({
    super.key,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '자기소개',
          style: TextStyle(
            fontFamily: 'KBO Dia Gothic',
            fontWeight: FontWeight.w500,
            fontSize: 15,
            color: AppColorStyles.black,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          (description == null || description!.trim().isEmpty)
              ? '자기소개가 없습니다.'
              : description!,
          style: const TextStyle(
            fontFamily: 'KBO Dia Gothic',
            fontWeight: FontWeight.w300,
            fontSize: 15,
            height: 1.67,
            color: AppColorStyles.black,
          ),
        ),
      ],
    );
  }
}
