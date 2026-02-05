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
    state = const TicketListState.loading();

    try {
      final dataSource = ref.read(ticketDataSourceProvider);
      final response = await dataSource.fetchMyTickets();
      final tickets = TicketMapper.toEntityList(response.tickets);

      if (tickets.isEmpty) {
        state = const TicketListState.empty();
      } else {
        state = TicketListState.loaded(tickets: tickets);
      }
    } catch (e) {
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
