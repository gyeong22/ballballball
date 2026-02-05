import 'package:flutter/material.dart';

import 'profile_text_field.dart';

class NicknameInputSection extends StatelessWidget {
  final TextEditingController controller;
  final bool isCheckingNickname;
  final String? errorMessage;
  final String? successMessage;
  final ValueChanged<String> onChanged;
  final VoidCallback onCheckNickname;

  const NicknameInputSection({
    super.key,
    required this.controller,
    required this.isCheckingNickname,
    required this.errorMessage,
    required this.successMessage,
    required this.onChanged,
    required this.onCheckNickname,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '닉네임',
          style: TextStyle(
            fontFamily: 'Gothic A1',
            fontWeight: FontWeight.w500,
            fontSize: 16,
            color: Color(0xFF121212),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ProfileTextField(
                controller: controller,
                hintText: '닉네임을 입력해주세요',
                maxLength: 12,
                onChanged: onChanged,
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 74,
              height: 56,
              child: OutlinedButton(
                onPressed: isCheckingNickname ? null : onCheckNickname,
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF0096E9),
                  side: const BorderSide(color: Color(0xFF0096E9)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  padding: EdgeInsets.zero,
                ),
                child: isCheckingNickname
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text(
                        '확인',
                        style: TextStyle(
                          fontFamily: 'KBO Dia Gothic',
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: Color(0xFF0096E9),
                        ),
                      ),
              ),
            ),
          ],
        ),
        if (errorMessage != null) ...[
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              errorMessage!,
              style: const TextStyle(
                fontFamily: 'KBO Dia Gothic',
                fontWeight: FontWeight.w300,
                fontSize: 12,
                color: Colors.red,
              ),
            ),
          ),
        ],
        if (successMessage != null) ...[
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              successMessage!,
              style: const TextStyle(
                fontFamily: 'KBO Dia Gothic',
                fontWeight: FontWeight.w300,
                fontSize: 12,
                color: Color(0xFF0096E9),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
