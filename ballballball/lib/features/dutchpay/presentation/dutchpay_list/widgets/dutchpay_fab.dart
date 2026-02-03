import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';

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
    return Padding(
      padding: const EdgeInsets.only(bottom: 6, right: 6),
      child: SizedBox(
        width: 72,
        height: 72,
        child: FloatingActionButton(
          heroTag: heroTag,
          backgroundColor: AppColorStyles.primary20,
          elevation: 4,
          shape: const CircleBorder(),
          onPressed: onPressed,
          child: const Icon(
            Icons.add,
            color: AppColorStyles.primary100,
            size: 40,
          ),
        ),
      ),
    );
  }
}
