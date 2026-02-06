import 'package:flutter/material.dart';

import 'profile_text_field.dart';

class CommentInputSection extends StatelessWidget {
  final TextEditingController controller;

  const CommentInputSection({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '내소개',
          style: TextStyle(
            fontFamily: 'Gothic A1',
            fontWeight: FontWeight.w500,
            fontSize: 16,
            color: Color(0xFF121212),
          ),
        ),
        const SizedBox(height: 8),
        ProfileTextField(
          controller: controller,
          hintText: '자기소개를 입력해주세요',
          maxLines: 2,
        ),
      ],
    );
  }
}
