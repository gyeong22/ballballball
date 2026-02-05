/// 티켓 엔티티
class TicketEntity {
  final int attendanceId;
  final String verificationId;
  final DateTime gameAt;
  final String? stadium;
  final String? homeTeam;
  final String? awayTeam;
  final String seat;

  const TicketEntity({
    required this.attendanceId,
    required this.verificationId,
    required this.gameAt,
    this.stadium,
    this.homeTeam,
    this.awayTeam,
    required this.seat,
  });

  /// 경기 날짜 포맷 (예: 2024.03.15)
  String get formattedDate {
    return '${gameAt.year}.${gameAt.month.toString().padLeft(2, '0')}.${gameAt.day.toString().padLeft(2, '0')}';
  }

  /// 경기 시간 포맷 (예: 19:00)
  String get formattedTime {
    return '${gameAt.hour.toString().padLeft(2, '0')}:${gameAt.minute.toString().padLeft(2, '0')}';
  }

  /// 경기 정보 (예: KIA vs LG)
  String get matchInfo {
    final home = homeTeam ?? '미정';
    final away = awayTeam ?? '미정';
    return '$home vs $away';
  }

  /// 요일
  String get dayOfWeek {
    const days = ['월', '화', '수', '목', '금', '토', '일'];
    return days[gameAt.weekday - 1];
  }
}
