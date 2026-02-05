import 'package:dio/dio.dart';
import '../dto/ticket_dto.dart';
import 'ticket_data_source.dart';

/// 티켓 DataSource 실제 API 구현
class TicketDataSourceImpl implements TicketDataSource {
  final Dio _dio;

  TicketDataSourceImpl(this._dio);

  @override
  Future<TicketListResponseDto> fetchMyTickets() async {
    final response = await _dio.get('/api/v1/tickets/verifications/me');

    // API 응답 구조:
    // {
    //   "code": "SUCCESS",
    //   "message": "api call success",
    //   "data": {
    //     "tickets": [...]
    //   }
    // }

    final data = response.data['data'] as Map<String, dynamic>;
    return TicketListResponseDto.fromJson(data);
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
