import 'package:flutter/material.dart';

import 'app_color_styles.dart';

class AppButtonStyles {
  AppButtonStyles._();

  /// 🔵 기본 아웃라인 버튼 (수정 등)
  static ButtonStyle outlinePrimary({
    double height = 52,
    double radius = 12,
    Color color =  const Color(0xFF0096E9),
  }) {
    return OutlinedButton.styleFrom(
      foregroundColor: color,
      side: BorderSide(color: color),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
      ),
      minimumSize: Size(0, height),
      padding: const EdgeInsets.symmetric(horizontal: 20),
    );
  }

  /// 🔵 기본 채워진 버튼 (참가하기)
  static ButtonStyle filledPrimary({
    double height = 52,
    double radius = 12,
    Color color = AppColorStyles.primary60,
  }) {
    return ElevatedButton.styleFrom(
      backgroundColor: color,
      foregroundColor: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
      ),
      minimumSize: Size(0, height),
      padding: const EdgeInsets.symmetric(horizontal: 20),
    );
  }

  /// ⚪ 모집 마감 / 비활성 버튼
  static ButtonStyle filledDisabled({
    double height = 52,
    double radius = 12,
    Color backgroundColor = const Color(0xFFE5E5EA), // iOS 회색
    Color foregroundColor = const Color(0xFF8E8E93),
  }) {
    return ElevatedButton.styleFrom(
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
      ),
      minimumSize: Size(0, height),
      padding: const EdgeInsets.symmetric(horizontal: 20),
    );
  }
}
