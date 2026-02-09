import 'package:flutter/material.dart';

import '../../../../../core/theme/app_fonts.dart';

/// 더치페이 에러 상태 뷰
class DutchpayErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const DutchpayErrorView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 48,
            color: Color(0xFF969696),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: KBODiaGothicTextStyle.medium(
              fontSize: 14,
              color: const Color(0xFF969696),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: onRetry,
            child: const Text('다시 시도'),
          ),
        ],
      ),
    );
  }
}
