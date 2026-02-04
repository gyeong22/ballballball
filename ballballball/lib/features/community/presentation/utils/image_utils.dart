import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../../../core/theme/app_color_styles.dart';

class ImageUtils {
  ImageUtils._();

  static const String _s3BaseUrl =
      'https://ballball3-s3-bucket.s3.ap-northeast-2.amazonaws.com/';

  static Widget buildImageWidget(String imagePath, {double? width}) {
    // HTTP URL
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

    // S3 key (ball3/로 시작하는 경우)
    if (imagePath.startsWith('ball3/')) {
      return Image.network(
        '$_s3BaseUrl$imagePath',
        width: width,
        fit: width != null ? BoxFit.cover : BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return _buildErrorPlaceholder(width);
        },
      );
    }

    // Base64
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
