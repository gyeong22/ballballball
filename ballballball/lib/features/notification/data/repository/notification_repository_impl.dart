import '../../domain/notification_entity.dart';
import '../../domain/notification_repository.dart';
import '../data_source/notification_data_source.dart';
import '../mapper/notification_mapper.dart';

/// 알림 Repository 구현
class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationDataSource _dataSource;

  NotificationRepositoryImpl(this._dataSource);

  @override
  Future<List<NotificationEntity>> getNotifications({
    int? cursor,
    int size = 20,
  }) async {
    try {
      final dtos = await _dataSource.fetchNotifications(
        cursor: cursor,
        size: size,
      );
      return NotificationMapper.toEntityList(dtos);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<int> getUnreadCount() async {
    try {
      return await _dataSource.fetchUnreadCount();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> markAsRead(int notificationId) async {
    try {
      await _dataSource.markAsRead(notificationId);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> markAllAsRead() async {
    try {
      await _dataSource.markAllAsRead();
    } catch (e) {
      rethrow;
    }
  }
}
