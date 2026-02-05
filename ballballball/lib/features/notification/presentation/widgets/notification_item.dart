import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../domain/notification_entity.dart';
import '../../domain/notification_type.dart';

/// 알림 아이템 위젯
class NotificationItem extends StatelessWidget {
  final NotificationEntity notification;
  final VoidCallback? onTap;

  const NotificationItem({
    super.key,
    required this.notification,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: notification.isUnread
              ? AppColorStyles.primary100.withValues(alpha: 0.05)
              : AppColorStyles.white,
          border: Border(
            bottom: BorderSide(
              color: AppColorStyles.gray5,
              width: 1,
            ),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 아이콘
            _buildIcon(),
            const SizedBox(width: 12),

            // 내용
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 타입 + 시간
                  Row(
                    children: [
                      Text(
                        notification.typeDisplayName,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColorStyles.primary100,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        notification.relativeTime,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColorStyles.gray2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  // 메시지
                  Text(
                    notification.message,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColorStyles.black,
                      fontWeight: notification.isUnread
                          ? FontWeight.w500
                          : FontWeight.normal,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            // 읽지 않음 표시
            if (notification.isUnread)
              Container(
                margin: const EdgeInsets.only(left: 8, top: 4),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: AppColorStyles.warning,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildIcon() {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColorStyles.gray5,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        _getIconData(notification.type),
        size: 20,
        color: AppColorStyles.gray1,
      ),
    );
  }

  IconData _getIconData(NotificationType type) {
    return switch (type) {
      NotificationType.chatMessage => Icons.chat_bubble_outline,
      NotificationType.companionApply => Icons.person_add_outlined,
      NotificationType.companionApproved => Icons.check_circle_outline,
      NotificationType.companionEnded => Icons.event_busy_outlined,
      NotificationType.communityComment => Icons.comment_outlined,
      NotificationType.communityReaction => Icons.favorite_border,
      NotificationType.balanceResult => Icons.poll_outlined,
      NotificationType.unknown => Icons.notifications_outlined,
    };
  }
}
