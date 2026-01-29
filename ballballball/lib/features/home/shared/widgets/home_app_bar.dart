import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../shared/widgets/app_bar/custom_app_bar.dart';

/// 홈 화면용 AppBar (뽈뽈뽈 로고 + 알림 + 채팅)
///
/// 커뮤니티 목록 화면과 동일한 스타일의 AppBar입니다.
///
/// 사용 예시:
/// ```dart
/// Scaffold(
///   appBar: HomeAppBar(
///     onNotificationTap: () => _navigateToNotifications(),
///     onChatTap: () => _navigateToChat(),
///   ),
///   body: ...,
/// )
/// ```
class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// 알림 버튼 탭 콜백
  final VoidCallback? onNotificationTap;

  /// 채팅 버튼 탭 콜백
  final VoidCallback? onChatTap;

  /// 알림 배지 표시 여부
  final bool showNotificationBadge;

  /// 배경색 (기본: 투명)
  final Color? backgroundColor;

  const HomeAppBar({
    super.key,
    this.onNotificationTap,
    this.onChatTap,
    this.showNotificationBadge = false,
    this.backgroundColor,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return CustomAppBar(
      backgroundColor: backgroundColor ?? Colors.transparent,
      elevation: 0,
      automaticallyImplyLeading: false,
      centerTitle: false,
      titleWidget: Padding(
        padding: const EdgeInsets.only(left: 9),
        child: Text(
          '뽈뽈뽈',
          style: KBODiaGothicTextStyle.bold(
            fontSize: 30,
            color: AppColorStyles.black,
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Row(
            children: [
              // 알림 버튼
              Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.notifications_none, size: 28),
                    color: AppColorStyles.black,
                    onPressed: onNotificationTap,
                  ),
                  if (showNotificationBadge)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFF1212),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 7),
              // 채팅 버튼
              IconButton(
                icon: const Icon(Icons.chat_bubble_outline, size: 28),
                color: AppColorStyles.black,
                onPressed: onChatTap,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
