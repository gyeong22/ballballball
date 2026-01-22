import 'package:flutter/material.dart';
import '../../../core/theme/app_color_styles.dart';
import '../../../core/theme/app_fonts.dart';

/// 메인 하단 네비게이션 바에 사용되는 아이템 정의
class NavigationItem {
  final IconData icon;
  final IconData? activeIcon;
  final String label;

  const NavigationItem({
    required this.icon,
    this.activeIcon,
    required this.label,
  });
}

/// 앱 메인 하단 네비게이션 바
///
/// 사용 예시:
/// ```dart
/// MainNavigationBar(
///   currentIndex: _currentIndex,
///   onTap: (index) => setState(() => _currentIndex = index),
///   items: [
///     NavigationItem(icon: Icons.home_outlined, activeIcon: Icons.home, label: '홈'),
///     NavigationItem(icon: Icons.people_outline, activeIcon: Icons.people, label: '동행'),
///     NavigationItem(icon: Icons.qr_code_scanner_outlined, activeIcon: Icons.qr_code_scanner, label: '티켓'),
///     NavigationItem(icon: Icons.forum_outlined, activeIcon: Icons.forum, label: '커뮤니티'),
///     NavigationItem(icon: Icons.person_outline, activeIcon: Icons.person, label: '마이'),
///   ],
/// )
/// ```
class MainNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<NavigationItem> items;
  final Color? backgroundColor;
  final Color? selectedItemColor;
  final Color? unselectedItemColor;
  final double elevation;

  const MainNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
    this.backgroundColor,
    this.selectedItemColor,
    this.unselectedItemColor,
    this.elevation = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColorStyles.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: elevation,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(
              items.length,
              (index) => _NavigationBarItem(
                item: items[index],
                isSelected: currentIndex == index,
                selectedColor: selectedItemColor ?? AppColorStyles.primary100,
                unselectedColor: unselectedItemColor ?? AppColorStyles.gray2,
                onTap: () => onTap(index),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavigationBarItem extends StatelessWidget {
  final NavigationItem item;
  final bool isSelected;
  final Color selectedColor;
  final Color unselectedColor;
  final VoidCallback onTap;

  const _NavigationBarItem({
    required this.item,
    required this.isSelected,
    required this.selectedColor,
    required this.unselectedColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? selectedColor : unselectedColor;
    final icon = isSelected ? (item.activeIcon ?? item.icon) : item.icon;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 4),
            Text(
              item.label,
              style: PretendardTextStyle.medium(
                fontSize: 11,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Material 3 스타일 NavigationBar를 사용하는 버전
class MainNavigationBar3 extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<NavigationItem> items;
  final Color? backgroundColor;
  final Color? indicatorColor;

  const MainNavigationBar3({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
    this.backgroundColor,
    this.indicatorColor,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      backgroundColor: backgroundColor ?? AppColorStyles.white,
      indicatorColor: indicatorColor ?? AppColorStyles.primary20,
      elevation: 0,
      height: 70,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: items.map((item) {
        return NavigationDestination(
          icon: Icon(item.icon, color: AppColorStyles.gray2),
          selectedIcon: Icon(
            item.activeIcon ?? item.icon,
            color: AppColorStyles.primary100,
          ),
          label: item.label,
        );
      }).toList(),
    );
  }
}
