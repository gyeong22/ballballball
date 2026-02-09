import 'package:flutter/material.dart';

class ImageLimitDialog extends StatelessWidget {
  const ImageLimitDialog({super.key});

  static Future<void> show(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) => const ImageLimitDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: const Text(
        '이미지 업로드는 한 번에 5개까지 가능합니다.',
        textAlign: TextAlign.center,
      ),
      actions: [
        Center(
          child: TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('확인'),
          ),
        ),
      ],
    );
  }
}
