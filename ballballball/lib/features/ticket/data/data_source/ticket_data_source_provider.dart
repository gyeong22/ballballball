import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/providers/dio_provider.dart';
import 'ticket_data_source.dart';
import 'ticket_data_source_impl.dart';

part 'ticket_data_source_provider.g.dart';

/// 티켓 DataSource Provider
@Riverpod(keepAlive: true)
TicketDataSource ticketDataSource(TicketDataSourceRef ref) {
  final dio = ref.watch(dioProvider);
  return TicketDataSourceImpl(dio);
}
