import 'notification_entity.dart';

/// 알림 Repository 인터페이스
///
/// Data Layer에서 구현하며, Presentation Layer에서 사용합니다.
abstract interface class NotificationRepository {
  /// 알림 목록 조회 (커서 기반 페이지네이션)
  ///
  /// [cursor] 커서 (마지막 알림 ID, null이면 처음부터)
  /// [size] 페이지 크기 (기본 20개)
  ///
  /// Returns: 알림 목록
  Future<List<NotificationEntity>> getNotifications({
    int? cursor,
    int size = 20,
  });

  /// 읽지 않은 알림 수 조회
  ///
  /// Returns: 읽지 않은 알림 수
  Future<int> getUnreadCount();

  /// 알림 읽음 처리
  ///
  /// [notificationId] 알림 ID
  Future<void> markAsRead(int notificationId);

  /// 전체 알림 읽음 처리
  Future<void> markAllAsRead();
}
