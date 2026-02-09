import 'package:flutter/material.dart';
import '../../../../../core/theme/app_fonts.dart';

/// 테스트용 로그인 버튼 (개발용 - 나중에 삭제 가능)
class TestLoginButton extends StatelessWidget {
  final VoidCallback onPressed;

  const TestLoginButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(double.infinity, 50),
          side: const BorderSide(color: Colors.grey, width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(
          '테스트용 로그인',
          style: KBODiaGothicTextStyle.medium(
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }
}
