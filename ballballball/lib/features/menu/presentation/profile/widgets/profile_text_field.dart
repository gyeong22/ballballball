import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';

class ProfileTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final int maxLines;
  final int? maxLength;
  final ValueChanged<String>? onChanged;

  const ProfileTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.maxLines = 1,
    this.maxLength,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      maxLength: maxLength,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(
          fontFamily: 'Gothic A1',
          fontWeight: FontWeight.w500,
          fontSize: 16,
          color: AppColorStyles.black,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColorStyles.gray4, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColorStyles.gray4, width: 1.5),
        ),
        counterText: '', // maxLength 카운터 숨기기
      ),
      style: const TextStyle(
        fontFamily: 'Gothic A1',
        fontWeight: FontWeight.w500,
        fontSize: 16,
        color: AppColorStyles.black,
      ),
    );
  }
}
