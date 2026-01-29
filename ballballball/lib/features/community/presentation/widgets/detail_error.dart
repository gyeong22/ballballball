import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';

class DetailError extends StatelessWidget {
  final String? message;

  const DetailError({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        message ?? '게시글을 불러오지 못했습니다.',
        style: KBODiaGothicTextStyle.medium(
          fontSize: 14,
          color: AppColorStyles.gray2,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
