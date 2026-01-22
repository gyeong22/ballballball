import 'package:flutter/material.dart';

/// 앱에서 사용하는 폰트 패밀리 상수
class AppFonts {
  AppFonts._();

  /// Pretendard 폰트 패밀리
  static const String pretendard = 'Pretendard';

  /// KBO Dia Gothic 폰트 패밀리
  static const String kboDiaGothic = 'KBODiaGothic';
}

/// Pretendard 폰트 TextStyle 헬퍼 클래스
class PretendardTextStyle {
  PretendardTextStyle._();

  static const String _fontFamily = AppFonts.pretendard;

  /// Thin (100)
  static TextStyle thin({
    double? fontSize,
    Color? color,
    double? height,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontWeight: FontWeight.w100,
      fontSize: fontSize,
      color: color,
      height: height,
      decoration: decoration,
    );
  }

  /// ExtraLight (200)
  static TextStyle extraLight({
    double? fontSize,
    Color? color,
    double? height,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontWeight: FontWeight.w200,
      fontSize: fontSize,
      color: color,
      height: height,
      decoration: decoration,
    );
  }

  /// Light (300)
  static TextStyle light({
    double? fontSize,
    Color? color,
    double? height,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontWeight: FontWeight.w300,
      fontSize: fontSize,
      color: color,
      height: height,
      decoration: decoration,
    );
  }

  /// Regular (400)
  static TextStyle regular({
    double? fontSize,
    Color? color,
    double? height,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontWeight: FontWeight.w400,
      fontSize: fontSize,
      color: color,
      height: height,
      decoration: decoration,
    );
  }

  /// Medium (500)
  static TextStyle medium({
    double? fontSize,
    Color? color,
    double? height,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontWeight: FontWeight.w500,
      fontSize: fontSize,
      color: color,
      height: height,
      decoration: decoration,
    );
  }

  /// SemiBold (600)
  static TextStyle semiBold({
    double? fontSize,
    Color? color,
    double? height,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontWeight: FontWeight.w600,
      fontSize: fontSize,
      color: color,
      height: height,
      decoration: decoration,
    );
  }

  /// Bold (700)
  static TextStyle bold({
    double? fontSize,
    Color? color,
    double? height,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontWeight: FontWeight.w700,
      fontSize: fontSize,
      color: color,
      height: height,
      decoration: decoration,
    );
  }

  /// ExtraBold (800)
  static TextStyle extraBold({
    double? fontSize,
    Color? color,
    double? height,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontWeight: FontWeight.w800,
      fontSize: fontSize,
      color: color,
      height: height,
      decoration: decoration,
    );
  }

  /// Black (900)
  static TextStyle black({
    double? fontSize,
    Color? color,
    double? height,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontWeight: FontWeight.w900,
      fontSize: fontSize,
      color: color,
      height: height,
      decoration: decoration,
    );
  }
}

/// KBO Dia Gothic 폰트 TextStyle 헬퍼 클래스
class KBODiaGothicTextStyle {
  KBODiaGothicTextStyle._();

  static const String _fontFamily = AppFonts.kboDiaGothic;

  /// Light (300)
  static TextStyle light({
    double? fontSize,
    Color? color,
    double? height,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontWeight: FontWeight.w300,
      fontSize: fontSize,
      color: color,
      height: height,
      decoration: decoration,
    );
  }

  /// Medium (500)
  static TextStyle medium({
    double? fontSize,
    Color? color,
    double? height,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontWeight: FontWeight.w500,
      fontSize: fontSize,
      color: color,
      height: height,
      decoration: decoration,
    );
  }

  /// Bold (700)
  static TextStyle bold({
    double? fontSize,
    Color? color,
    double? height,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontWeight: FontWeight.w700,
      fontSize: fontSize,
      color: color,
      height: height,
      decoration: decoration,
    );
  }
}