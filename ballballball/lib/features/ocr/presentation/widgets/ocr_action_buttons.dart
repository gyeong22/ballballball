import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';

/// OCR 하단 액션 버튼들
class OcrActionButtons extends StatelessWidget {
  final VoidCallback? onGalleryTap;
  final VoidCallback? onCaptureTap;
  final VoidCallback? onFlashTap;
  final bool isFlashOn;
  final bool isEnabled;

  const OcrActionButtons({
    super.key,
    this.onGalleryTap,
    this.onCaptureTap,
    this.onFlashTap,
    this.isFlashOn = false,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _ActionButton(
          icon: Icons.photo_library_outlined,
          label: '갤러리',
          onTap: isEnabled ? onGalleryTap : null,
        ),
        _CaptureButton(
          onTap: isEnabled ? onCaptureTap : null,
        ),
        _ActionButton(
          icon: isFlashOn ? Icons.flash_on : Icons.flash_off,
          label: '플래시',
          onTap: isEnabled ? onFlashTap : null,
        ),
      ],
    );
  }
}

/// 액션 버튼 (갤러리, 플래시)
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColorStyles.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColorStyles.white, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: AppColorStyles.white,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

/// 촬영 버튼
class _CaptureButton extends StatelessWidget {
  final VoidCallback? onTap;

  const _CaptureButton({this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColorStyles.white, width: 4),
        ),
        padding: const EdgeInsets.all(4),
        child: Container(
          decoration: const BoxDecoration(
            color: AppColorStyles.white,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
