import 'package:flutter/material.dart';

/// 결제 로딩 상태 뷰
class PaymentLoadingView extends StatelessWidget {
  final String message;

  const PaymentLoadingView({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 12),
          Text(message),
        ],
      ),
    );
  }
}
