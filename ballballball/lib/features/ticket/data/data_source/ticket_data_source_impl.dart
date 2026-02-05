import 'package:dio/dio.dart';
import '../dto/ticket_dto.dart';
import 'ticket_data_source.dart';

/// 티켓 DataSource 실제 API 구현
class TicketDataSourceImpl implements TicketDataSource {
  final Dio _dio;

  TicketDataSourceImpl(this._dio);

  @override
  Future<TicketListResponseDto> fetchMyTickets() async {
    print('🎫 [TICKET] 티켓 목록 조회 시작');
    try {
      final response = await _dio.get('/api/v1/tickets/verifications/me');
      print('🎫 [TICKET] API 응답: ${response.data}');

      final data = response.data['data'] as Map<String, dynamic>;
      print('🎫 [TICKET] data 파싱: $data');

      final result = TicketListResponseDto.fromJson(data);
      print('🎫 [TICKET] DTO 변환 완료: ${result.tickets.length}개');

      return result;
    } catch (e, stack) {
      print('🎫 [TICKET] 에러 발생: $e');
      print('🎫 [TICKET] 스택: $stack');
      rethrow;
    }
  }

  @override
  Future<TicketDto> fetchTicketDetail(int attendanceId) async {
    final response = await _dio.get(
      '/api/v1/tickets/verifications/me/$attendanceId',
    );

    final data = response.data['data'] as Map<String, dynamic>;
    return TicketDto.fromJson(data);
  }
}
