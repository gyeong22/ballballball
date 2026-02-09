import 'package:flutter/material.dart';

/// 더치페이 FAB (Floating Action Button)
class DutchpayFab extends StatelessWidget {
  final VoidCallback onPressed;
  final String heroTag;

  const DutchpayFab({
    super.key,
    required this.onPressed,
    this.heroTag = 'dutchpay_fab',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFFBFE6FF), Color(0xFFE9D9FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFBFE6FF).withAlpha(100),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: FloatingActionButton(
        heroTag: heroTag,
        backgroundColor: Colors.transparent,
        elevation: 0,
        onPressed: onPressed,
        child: const Icon(Icons.add, color: Colors.white, size: 20),
      ),
    );
  }
}
