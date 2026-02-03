import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';

/// 알리기 버튼
class DutchpayNotifyButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const DutchpayNotifyButton({
    super.key,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(
            color: AppColorStyles.primary100.withValues(alpha: 0.5),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20),
        ),
        child: Text(
          '알리기',
          style: PretendardTextStyle.medium(
            fontSize: 13,
            color: AppColorStyles.primary100,
          ),
        ),
      ),
    );
  }
}

/// 결제하기 버튼
class DutchpayPayButton extends StatelessWidget {
  final VoidCallback onPressed;

  const DutchpayPayButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColorStyles.primary100,
          foregroundColor: AppColorStyles.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          elevation: 0,
        ),
        child: Text(
          '결제하기',
          style: PretendardTextStyle.semiBold(
            fontSize: 13,
            color: AppColorStyles.white,
          ),
        ),
      ),
    );
  }
}
