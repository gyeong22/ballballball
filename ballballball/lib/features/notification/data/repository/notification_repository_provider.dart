import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/notification_repository.dart';
import '../data_source/notification_data_source_provider.dart';
import 'notification_repository_impl.dart';

part 'notification_repository_provider.g.dart';

@riverpod
NotificationRepository notificationRepository(NotificationRepositoryRef ref) {
  final dataSource = ref.watch(notificationDataSourceProvider);
  return NotificationRepositoryImpl(dataSource);
}
