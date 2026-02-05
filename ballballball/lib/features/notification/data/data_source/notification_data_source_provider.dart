import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/providers/dio_provider.dart';
import 'notification_data_source.dart';
import 'notification_data_source_impl.dart';

part 'notification_data_source_provider.g.dart';

@riverpod
NotificationDataSource notificationDataSource(NotificationDataSourceRef ref) {
  final dio = ref.watch(dioProvider);
  return NotificationDataSourceImpl(dio);
}
