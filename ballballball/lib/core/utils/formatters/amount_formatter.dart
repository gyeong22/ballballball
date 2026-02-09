/// 금액 포맷팅 유틸리티
///
/// 더치페이, 커뮤니티 등 전체 앱에서 사용하는 금액 포맷팅 기능 제공
class AmountFormatter {
  AmountFormatter._();

  /// 금액을 천단위 콤마 형식으로 변환
  ///
  /// 예: 1234567 -> "1,234,567"
  static String format(int amount) {
    final str = amount.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(str[i]);
    }
    return buffer.toString();
  }

  /// 금액을 원 단위로 변환
  ///
  /// 예: 1234567 -> "1,234,567원"
  static String formatWithUnit(int amount) {
    return '${format(amount)}원';
  }
}
