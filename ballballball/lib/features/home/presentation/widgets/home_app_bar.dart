import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/app_color_styles.dart';

/// 홈 화면 전용 AppBar
///
/// 왼쪽: 프로필 아이콘 (이미지가 있으면 이미지, 없으면 기본 아이콘)
/// 오른쪽: 알림 버튼, 채팅 버튼
class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? profileImageUrl;
  final VoidCallback? onProfileTap;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onChatTap;
  final int notificationCount;
  final int chatCount;
  final Color? backgroundColor;

  const HomeAppBar({
    super.key,
    this.profileImageUrl,
    this.onProfileTap,
    this.onNotificationTap,
    this.onChatTap,
    this.notificationCount = 0,
    this.chatCount = 0,
    this.backgroundColor,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? AppColorStyles.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      leadingWidth: 68,
      leading: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: _buildProfileButton(),
      ),
      actions: [
        _buildIconButton(
          icon: Icons.notifications_outlined,
          onTap: onNotificationTap,
          badgeCount: notificationCount,
        ),
        const SizedBox(width: 4),
        _buildIconButton(
          icon: Icons.chat_bubble_outline,
          onTap: onChatTap,
          badgeCount: chatCount,
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  Widget _buildProfileButton() {
    return GestureDetector(
      onTap: onProfileTap,
      child: Center(
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColorStyles.gray5,
            border: Border.all(
              color: AppColorStyles.gray4,
              width: 1,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: profileImageUrl != null
              ? Image.network(
                  profileImageUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => _buildDefaultProfileIcon(),
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return _buildDefaultProfileIcon();
                  },
                )
              : _buildDefaultProfileIcon(),
        ),
      ),
    );
  }

  Widget _buildDefaultProfileIcon() {
    return const Center(
      child: Icon(
        Icons.person,
        size: 22,
        color: AppColorStyles.gray3,
      ),
    );
  }

  Widget _buildIconButton({
    required IconData icon,
    VoidCallback? onTap,
    int badgeCount = 0,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(
              icon,
              size: 26,
              color: AppColorStyles.black,
            ),
            if (badgeCount > 0)
              Positioned(
                right: -4,
                top: -4,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColorStyles.warning,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: Text(
                    badgeCount > 99 ? '99+' : badgeCount.toString(),
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: AppColorStyles.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
