import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../companion/presentation/detail/screen/companion_detail_screen.dart';
import '../../../community/presentation/community_detail/community_detail_screen.dart';
import '../../../home/presentation/screen/balance_game_detail_screen.dart';
import '../../domain/notification_entity.dart';
import '../../domain/notification_type.dart';
import '../provider/notification_list_provider.dart';
import '../provider/notification_list_state.dart';
import '../widgets/notification_item.dart';

/// 알림 목록 화면
class NotificationListScreen extends ConsumerStatefulWidget {
  const NotificationListScreen({super.key});

  @override
  ConsumerState<NotificationListScreen> createState() =>
      _NotificationListScreenState();
}

class _NotificationListScreenState
    extends ConsumerState<NotificationListScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(notificationListNotifierProvider.notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(notificationListNotifierProvider);

    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          '알림',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColorStyles.black,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: AppColorStyles.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          TextButton(
            onPressed: () {
              ref.read(notificationListNotifierProvider.notifier).markAllAsRead();
            },
            child: Text(
              '전체 읽음',
              style: TextStyle(
                fontSize: 14,
                color: AppColorStyles.primary100,
              ),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(notificationListNotifierProvider.notifier).refresh();
        },
        child: _buildBody(state),
      ),
    );
  }

  Widget _buildBody(NotificationListState state) {
    return state.when(
      initial: () => const Center(child: CircularProgressIndicator()),
      loading: () => const Center(child: CircularProgressIndicator()),
      loaded: (notifications, hasMore, nextCursor) => _buildNotificationList(
        notifications,
        hasMore: hasMore,
        isLoadingMore: false,
      ),
      loadingMore: (notifications) => _buildNotificationList(
        notifications,
        hasMore: true,
        isLoadingMore: true,
      ),
      error: (message) => _buildError(message),
      empty: () => _buildEmpty(),
    );
  }

  Widget _buildNotificationList(
    List<NotificationEntity> notifications, {
    required bool hasMore,
    required bool isLoadingMore,
  }) {
    return ListView.builder(
      controller: _scrollController,
      itemCount: notifications.length + (isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == notifications.length) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final notification = notifications[index];
        return NotificationItem(
          notification: notification,
          onTap: () => _onNotificationTap(notification),
        );
      },
    );
  }

  Widget _buildError(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 48,
            color: AppColorStyles.gray2,
          ),
          const SizedBox(height: 16),
          Text(
            '알림을 불러올 수 없습니다',
            style: TextStyle(
              fontSize: 16,
              color: AppColorStyles.gray2,
            ),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () {
              ref.read(notificationListNotifierProvider.notifier).refresh();
            },
            child: const Text('다시 시도'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_none,
            size: 64,
            color: AppColorStyles.gray3,
          ),
          const SizedBox(height: 16),
          Text(
            '알림이 없습니다',
            style: TextStyle(
              fontSize: 16,
              color: AppColorStyles.gray2,
            ),
          ),
        ],
      ),
    );
  }

  void _onNotificationTap(NotificationEntity notification) {
    // 읽음 처리
    if (notification.isUnread) {
      ref
          .read(notificationListNotifierProvider.notifier)
          .markAsRead(notification.id);
    }

    // 타입에 따라 해당 화면으로 이동
    _navigateToDetail(notification);
  }

  void _navigateToDetail(NotificationEntity notification) {
    final referenceId = notification.referenceId;
    if (referenceId == null) return;

    switch (notification.type) {
      case NotificationType.chatMessage:
        // 채팅 알림 -> 동행 상세 화면으로 이동 (채팅은 동행 상세에서 접근)
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => CompanionDetailScreen(companionId: referenceId),
          ),
        );
        break;
      case NotificationType.companionApply:
      case NotificationType.companionApproved:
      case NotificationType.companionEnded:
        // 동행 상세 화면으로 이동
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => CompanionDetailScreen(companionId: referenceId),
          ),
        );
        break;
      case NotificationType.communityComment:
      case NotificationType.communityReaction:
        // 게시글 상세 화면으로 이동
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => CommunityDetailScreen(postId: referenceId),
          ),
        );
        break;
      case NotificationType.balanceResult:
        // 밸런스 결과 화면으로 이동
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => BalanceGameDetailScreen(postId: referenceId),
          ),
        );
        break;
      case NotificationType.unknown:
        break;
    }
  }
}
