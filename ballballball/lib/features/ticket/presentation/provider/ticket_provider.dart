import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/data_source/ticket_data_source_provider.dart';
import '../../data/mapper/ticket_mapper.dart';
import 'ticket_state.dart';

part 'ticket_provider.g.dart';

/// 티켓 목록 Notifier
@riverpod
class TicketListNotifier extends _$TicketListNotifier {
  @override
  TicketListState build() {
    loadTickets();
    return const TicketListState.initial();
  }

  /// 티켓 목록 로드
  Future<void> loadTickets() async {
    print('🎫 [Provider] loadTickets 시작');
    state = const TicketListState.loading();

    try {
      final dataSource = ref.read(ticketDataSourceProvider);
      print('🎫 [Provider] fetchMyTickets 호출');
      final response = await dataSource.fetchMyTickets();
      print('🎫 [Provider] 응답 받음: ${response.tickets.length}개');
      final tickets = TicketMapper.toEntityList(response.tickets);
      print('🎫 [Provider] 엔티티 변환 완료: ${tickets.length}개');

      if (tickets.isEmpty) {
        print('🎫 [Provider] 티켓 없음 -> empty 상태');
        state = const TicketListState.empty();
      } else {
        print('🎫 [Provider] 티켓 있음 -> loaded 상태');
        state = TicketListState.loaded(tickets: tickets);
      }
    } catch (e, stack) {
      print('🎫 [Provider] 에러 발생: $e');
      print('🎫 [Provider] 스택: $stack');
      state = TicketListState.error(message: e.toString());
    }
  }

  /// 새로고침
  Future<void> refresh() async {
    await loadTickets();
  }
}

/// 티켓 상세 Notifier
@riverpod
class TicketDetailNotifier extends _$TicketDetailNotifier {
  @override
  TicketDetailState build(int attendanceId) {
    loadTicketDetail(attendanceId);
    return const TicketDetailState.initial();
  }

  /// 티켓 상세 로드
  Future<void> loadTicketDetail(int attendanceId) async {
    state = const TicketDetailState.loading();

    try {
      final dataSource = ref.read(ticketDataSourceProvider);
      final response = await dataSource.fetchTicketDetail(attendanceId);
      final ticket = TicketMapper.toEntity(response);

      state = TicketDetailState.loaded(ticket: ticket);
    } catch (e) {
      state = TicketDetailState.error(message: e.toString());
    }
  }

  /// 새로고침
  Future<void> refresh() async {
    await loadTicketDetail(attendanceId);
  }
}
