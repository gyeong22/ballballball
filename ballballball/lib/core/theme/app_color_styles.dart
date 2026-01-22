import 'package:flutter/material.dart';

/// 앱 전체에서 사용하는 컬러 스타일 정의
/// 모든 컬러는 HEX 코드로 정의되어 있습니다.
///
/// 사용 예시:
/// ```dart
/// Container(
///   color: AppColorStyles.primary100,
///   child: Text(
///     'Hello',
///     style: TextStyle(color: AppColorStyles.textPrimary),
///   ),
/// )
/// ```
class AppColorStyles {
  AppColorStyles._(); // 인스턴스화 방지를 위한 private 생성자

  // ====== Natural Colour (중립 컬러) ======

  /// Black - 검정색
  static const Color black = Color(0xFF000000);

  /// Gray 1 - 진한 회색
  static const Color gray1 = Color(0xFF4B4B48);

  /// Gray 2 - 중간 회색
  static const Color gray2 = Color(0xFF797979);

  /// Gray 3 - 밝은 회색
  static const Color gray3 = Color(0xFFA8A9A9);

  /// Gray 4 - 매우 밝은 회색
  static const Color gray4 = Color(0xFFD9D9D9);

  static const Color gray5 = Color(0xFFF2F2F2);

  /// White - 흰색
  static const Color white = Color(0xFFFFFFFF);

  // ====== Primary Color (주요 컬러 - 파란색 계열) ======

  /// Primary 100 - 가장 진한 파란색 (메인 브랜드 컬러)
  static const Color primary100 = Color(0xFF0098E9);

  /// Primary 80 - 진한 파란색
  static const Color primary80 = Color(0xFF52C1FF);

  /// Primary 60 - 중간 파란색
  static const Color primary60 = Color(0xFF85D3FF);

  /// Primary 40 - 밝은 파란색
  static const Color primary40 = Color(0xFFB8E5FF);

  /// Primary 20 - 매우 밝은 파란색 (배경용)
  static const Color primary20 = Color(0xFFF6FAF9);

  // ====== Secondary Color - Orange (주황색 계열) ======

  /// Secondary Orange 100 - 가장 진한 주황색
  static const Color secondaryOrange100 = Color(0xFFFF9C00);

  /// Secondary Orange 80 - 진한 주황색
  static const Color secondaryOrange80 = Color(0xFFFFAB1A);

  /// Secondary Orange 60 - 중간 주황색
  static const Color secondaryOrange60 = Color(0xFFFFBA4D);

  /// Secondary Orange 40 - 밝은 주황색
  static const Color secondaryOrange40 = Color(0xFFFFCE80);

  /// Secondary Orange 20 - 매우 밝은 주황색
  static const Color secondaryOrange20 = Color(0xFFFFE1B3);

  // ====== Rating Color (평점 컬러) ======

  /// Rating - 별점/평점용 오렌지
  static const Color rating = Color(0xFFFFAD30);

  // ====== Warning Color (경고 컬러) ======

  /// Warning - 경고/주의용 빨간색
  static const Color warning = Color(0xFFF94A59);

  /// Warning Light - 밝은 경고 색상 (배경용)
  static const Color warningLight = Color(0xFFFFE5E7);

  // ====== Success Color (성공 컬러) ======

  /// Success - 성공/완료용 초록색
  static const Color success = Color(0xFF31BD67);

  // ====== Secondary Color - Cyan (청록색 계열) ======

  /// Secondary Cyan 100 - 가장 진한 청록색
  static const Color secondaryCyan100 = Color(0xFF00F9C0);

  /// Secondary Cyan 80 - 진한 청록색
  static const Color secondaryCyan80 = Color(0xFF1FFAC1A);

  /// Secondary Cyan 60 - 중간 청록색
  static const Color secondaryCyan60 = Color(0xFF1FFB4AD);

  /// Secondary Cyan 40 - 밝은 청록색
  static const Color secondaryCyan40 = Color(0xFFFFCE80);

  /// Secondary Cyan 20 - 매우 밝은 청록색
  static const Color secondaryCyan20 = Color(0xFFFFE1B3);

  // ====== Secondary Color - Blue (보라빛 파란색 계열) ======

  /// Secondary Blue 100 - 가장 진한 보라빛 파란색
  static const Color secondaryBlue100 = Color(0xFF0000FF);

  /// Secondary Blue 80 - 진한 보라빛 파란색
  static const Color secondaryBlue80 = Color(0xFF4D4DFF);

  /// Secondary Blue 60 - 중간 보라빛 파란색
  static const Color secondaryBlue60 = Color(0xFF8080FF);

  /// Secondary Blue 40 - 밝은 보라빛 파란색
  static const Color secondaryBlue40 = Color(0xFFB3B3FF);

  /// Secondary Blue 20 - 매우 밝은 보라빛 파란색
  static const Color secondaryBlue20 = Color(0xFFE6E6FF);

  // ====== 텍스트 컬러 (편의성을 위한 별칭) ======

  /// 주요 텍스트 컬러 (검정)
  static const Color textPrimary = black;

  /// 보조 텍스트 컬러 (진한 회색)
  static const Color textSecondary = gray1;

  /// 비활성 텍스트 컬러 (중간 회색)
  static const Color textDisabled = gray2;

  /// 힌트 텍스트 컬러 (밝은 회색)
  static const Color textHint = gray3;

  /// 흰색 텍스트 컬러
  static const Color textWhite = white;

  // ====== 배경 컬러 (편의성을 위한 별칭) ======

  /// 주요 배경 컬러 (흰색)
  static const Color backgroundPrimary = white;

  /// 보조 배경 컬러 (매우 밝은 회색)
  static const Color backgroundSecondary = gray4;

  /// 비활성 배경 컬러 (밝은 회색)
  static const Color backgroundDisabled = gray3;

  // ====== 테두리 컬러 (편의성을 위한 별칭) ======

  /// 기본 테두리 컬러
  static const Color borderDefault = gray3;

  /// 포커스 테두리 컬러
  static const Color borderFocus = primary100;

  /// 에러 테두리 컬러
  static const Color borderError = warning;

  // ====== 유틸리티 함수 ======

  /// 투명도를 적용한 컬러 반환 (0.0 ~ 1.0)
  static Color withOpacity(Color color, double opacity) {
    return color.withValues(alpha: opacity);
  }

  /// HEX 문자열을 Color로 변환
  /// 예: hexToColor('#FF5733') 또는 hexToColor('FF5733')
  static Color hexToColor(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('FF');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  /// Color를 HEX 문자열로 변환
  static String colorToHex(Color color) {
    return '#${color.toARGB32().toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}';
  }
}