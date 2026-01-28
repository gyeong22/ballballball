import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';

class TitleField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const TitleField({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: KBODiaGothicTextStyle.light(
        fontSize: 20,
        color: AppColorStyles.black,
        height: 1.05,
      ),
      decoration: InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        hintText: '제목',
        hintStyle: KBODiaGothicTextStyle.light(
          fontSize: 20,
          color: AppColorStyles.gray3,
          height: 1.05,
        ),
        border: InputBorder.none,
      ),
    );
  }
}
