import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repository/notification_repository_provider.dart';
import '../../domain/notification_entity.dart';
import 'notification_list_state.dart';

part 'notification_list_provider.g.dart';

/// 알림 목록 Provider
@riverpod
class NotificationListNotifier extends _$NotificationListNotifier {
  static const int _pageSize = 20;

  // 현재 로드된 알림 목록 (내부 상태 관리용)
  List<NotificationEntity> _notifications = [];
  bool _hasMore = true;
  int? _nextCursor;

  @override
  NotificationListState build() {
    _loadNotifications();
    return const NotificationListState.initial();
  }

  /// 알림 목록 로드
  Future<void> _loadNotifications() async {
    state = const NotificationListState.loading();

    try {
      final repository = ref.read(notificationRepositoryProvider);
      final notifications = await repository.getNotifications(size: _pageSize);

      _notifications = notifications;
      _hasMore = notifications.length >= _pageSize;
      _nextCursor = notifications.isNotEmpty ? notifications.last.id : null;

      if (notifications.isEmpty) {
        state = const NotificationListState.empty();
      } else {
        state = NotificationListState.loaded(
          notifications: _notifications,
          hasMore: _hasMore,
          nextCursor: _nextCursor,
        );
      }
    } catch (e) {
      state = NotificationListState.error(e.toString());
    }
  }

  /// 더 불러오기
  Future<void> loadMore() async {
    if (!_hasMore) return;
    if (_notifications.isEmpty) return;

    // 이미 로딩 중이면 무시
    final isLoadingMore = state.maybeWhen(
      loadingMore: (_) => true,
      orElse: () => false,
    );
    if (isLoadingMore) return;

    state = NotificationListState.loadingMore(notifications: _notifications);

    try {
      final repository = ref.read(notificationRepositoryProvider);
      final newNotifications = await repository.getNotifications(
        cursor: _nextCursor,
        size: _pageSize,
      );

      _notifications = [..._notifications, ...newNotifications];
      _hasMore = newNotifications.length >= _pageSize;
      _nextCursor = newNotifications.isNotEmpty ? newNotifications.last.id : null;

      state = NotificationListState.loaded(
        notifications: _notifications,
        hasMore: _hasMore,
        nextCursor: _nextCursor,
      );
    } catch (e) {
      // 실패 시 이전 상태로 복원
      state = NotificationListState.loaded(
        notifications: _notifications,
        hasMore: _hasMore,
        nextCursor: _nextCursor,
      );
    }
  }

  /// 새로고침
  Future<void> refresh() async {
    _notifications = [];
    _hasMore = true;
    _nextCursor = null;
    await _loadNotifications();
  }

  /// 알림 읽음 처리
  Future<void> markAsRead(int notificationId) async {
    try {
      final repository = ref.read(notificationRepositoryProvider);
      await repository.markAsRead(notificationId);

      // 로컬 상태 업데이트
      _updateNotificationReadStatus(notificationId, true);

      // 읽지 않은 개수 갱신
      ref.invalidate(unreadNotificationCountProvider);
    } catch (e) {
      // 에러 무시 (UI에는 이미 반영됨)
    }
  }

  /// 전체 읽음 처리
  Future<void> markAllAsRead() async {
    try {
      final repository = ref.read(notificationRepositoryProvider);
      await repository.markAllAsRead();

      // 로컬 상태 업데이트
      _markAllNotificationsAsRead();

      // 읽지 않은 개수 갱신
      ref.invalidate(unreadNotificationCountProvider);
    } catch (e) {
      // 에러 무시
    }
  }

  void _updateNotificationReadStatus(int notificationId, bool isRead) {
    _notifications = _notifications.map((n) {
      if (n.id == notificationId) {
        return n.copyWith(isRead: isRead);
      }
      return n;
    }).toList();

    _updateState();
  }

  void _markAllNotificationsAsRead() {
    _notifications = _notifications
        .map((n) => n.copyWith(isRead: true))
        .toList();

    _updateState();
  }

  void _updateState() {
    if (_notifications.isEmpty) {
      state = const NotificationListState.empty();
    } else {
      state = NotificationListState.loaded(
        notifications: _notifications,
        hasMore: _hasMore,
        nextCursor: _nextCursor,
      );
    }
  }
}

/// 읽지 않은 알림 수 Provider
@riverpod
Future<int> unreadNotificationCount(UnreadNotificationCountRef ref) async {
  final repository = ref.watch(notificationRepositoryProvider);
  return repository.getUnreadCount();
}
