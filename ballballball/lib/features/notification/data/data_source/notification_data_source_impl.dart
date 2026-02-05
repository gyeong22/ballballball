import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../dto/notification_dto.dart';
import 'notification_data_source.dart';

/// 알림 DataSource 구현체
class NotificationDataSourceImpl implements NotificationDataSource {
  final Dio _dio;

  NotificationDataSourceImpl(this._dio);

  @override
  Future<List<NotificationDto>> fetchNotifications({
    int? cursor,
    int size = 20,
  }) async {
    final response = await _dio.get(
      '/api/v1/notifications',
      queryParameters: {
        if (cursor != null) 'cursor': cursor,
        'size': size,
      },
    );

    debugPrint('🔔 [Notification API] response: ${response.data}');

    final data = response.data['data'] as List<dynamic>?;
    if (data == null) {
      debugPrint('🔔 [Notification API] data is null!');
      return [];
    }

    return data
        .map((json) {
          debugPrint('🔔 [Notification API] item: $json');
          return NotificationDto.fromJson(json as Map<String, dynamic>);
        })
        .toList();
  }

  @override
  Future<int> fetchUnreadCount() async {
    final response = await _dio.get('/api/v1/notifications/unread-count');
    return response.data['data'] as int;
  }

  @override
  Future<void> markAsRead(int notificationId) async {
    await _dio.patch('/api/v1/notifications/$notificationId/read');
  }

  @override
  Future<void> markAllAsRead() async {
    await _dio.patch('/api/v1/notifications/read-all');
  }
}
