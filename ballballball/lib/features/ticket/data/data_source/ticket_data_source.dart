import '../dto/ticket_dto.dart';

/// 티켓 DataSource 인터페이스
abstract class TicketDataSource {
  /// 내 티켓 목록 조회
  Future<TicketListResponseDto> fetchMyTickets();

  /// 티켓 상세 조회
  Future<TicketDto> fetchTicketDetail(int attendanceId);
}
