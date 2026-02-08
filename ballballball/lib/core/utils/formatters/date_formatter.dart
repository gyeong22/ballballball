/// 날짜 포맷팅 유틸리티
///
/// 더치페이, 커뮤니티 등 전체 앱에서 사용하는 날짜 포맷팅 기능 제공
class DateFormatter {
  DateFormatter._();

  static const List<String> _weekdays = ['월', '화', '수', '목', '금', '토', '일'];

  /// ISO 8601 날짜를 한국 형식으로 변환 (긴 형식)
  ///
  /// 예: "2024-02-08T15:30:00+09:00" -> "2024.02.08(목) 15:30"
  static String formatFull(String isoDate) {
    try {
      final dt = _parseDateTime(isoDate);
      final wd = _weekdays[dt.weekday - 1];
      return '${dt.year}.${_pad(dt.month)}.${_pad(dt.day)}($wd) ${_pad(dt.hour)}:${_pad(dt.minute)}';
    } catch (_) {
      return isoDate;
    }
  }

  /// 짧은 형식 (년도 2자리)
  ///
  /// 예: "2024-02-08T15:30:00+09:00" -> "24. 02. 08.(목) 15:30"
  static String formatShort(String isoDate) {
    try {
      final dt = _parseDateTime(isoDate);
      final wd = _weekdays[dt.weekday - 1];
      final year = dt.year.toString().substring(2);
      return '$year. ${_pad(dt.month)}. ${_pad(dt.day)}.($wd) ${_pad(dt.hour)}:${_pad(dt.minute)}';
    } catch (_) {
      return isoDate;
    }
  }

  /// 날짜만 (시간 제외)
  ///
  /// 예: "2024-02-08T15:30:00+09:00" -> "2024.02.08(목)"
  static String formatDateOnly(String isoDate) {
    try {
      final dt = _parseDateTime(isoDate);
      final wd = _weekdays[dt.weekday - 1];
      return '${dt.year}.${_pad(dt.month)}.${_pad(dt.day)}($wd)';
    } catch (_) {
      return isoDate;
    }
  }

  /// ISO 8601 문자열을 DateTime으로 파싱
  ///
  /// - 오프셋 정보가 포함된 ISO 8601 문자열을 올바르게 파싱
  /// - 로컬 타임존으로 변환하여 반환
  static DateTime _parseDateTime(String isoDate) {
    try {
      // DateTime.parse()는 오프셋을 자동으로 처리함
      final dt = DateTime.parse(isoDate);
      // UTC 시간이면 로컬로 변환, 이미 로컬이면 그대로 반환
      return dt.isUtc ? dt.toLocal() : dt;
    } catch (_) {
      // 파싱 실패 시 현재 시간 반환
      return DateTime.now();
    }
  }

  /// 숫자를 2자리로 패딩
  static String _pad(int n) => n.toString().padLeft(2, '0');
}
