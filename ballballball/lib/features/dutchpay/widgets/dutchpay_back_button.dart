import 'package:flutter/material.dart';
import '../../../core/theme/app_color_styles.dart';

class DutchpayBackButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final double size;

  const DutchpayBackButton({
    super.key,
    this.onPressed,
    this.size = 28,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.chevron_left, size: size, color: AppColorStyles.black),
      onPressed: onPressed ?? () => Navigator.of(context).pop(),
    );
  }
}
