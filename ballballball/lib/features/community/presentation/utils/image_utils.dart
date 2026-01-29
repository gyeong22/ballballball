import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../../../core/theme/app_color_styles.dart';

class ImageUtils {
  ImageUtils._();

  static Widget buildImageWidget(String imagePath, {double? width}) {
    if (imagePath.startsWith('http')) {
      return Image.network(
        imagePath,
        width: width,
        fit: width != null ? BoxFit.cover : BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return _buildErrorPlaceholder(width);
        },
      );
    }

    final bytes = decodeBase64Image(imagePath);
    if (bytes == null) {
      return _buildErrorPlaceholder(width);
    }

    return Image.memory(
      bytes,
      width: width,
      fit: width != null ? BoxFit.cover : BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return _buildErrorPlaceholder(width);
      },
    );
  }

  static Uint8List? decodeBase64Image(String raw) {
    try {
      final cleaned = raw.contains(',') ? raw.split(',').last : raw;
      return base64Decode(cleaned);
    } catch (_) {
      return null;
    }
  }

  static Widget _buildErrorPlaceholder(double? width) {
    return Container(
      width: width ?? 200,
      height: 150,
      color: AppColorStyles.gray4,
      child: const Icon(Icons.broken_image, color: AppColorStyles.gray2),
    );
  }
}
