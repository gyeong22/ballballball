import 'package:flutter/material.dart';
import '../../../core/theme/app_color_styles.dart';
import 'main_navigation_bar.dart';

/// 하단 네비게이션 바가 포함된 메인 Scaffold
///
/// 사용 예시:
/// ```dart
/// MainScaffold(
///   currentIndex: _currentIndex,
///   onNavigationTap: (index) => setState(() => _currentIndex = index),
///   body: _pages[_currentIndex],
/// )
/// ```
class MainScaffold extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onNavigationTap;
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final List<NavigationItem>? navigationItems;
  final Color? backgroundColor;
  final bool extendBody;
  final bool resizeToAvoidBottomInset;

  const MainScaffold({
    super.key,
    required this.currentIndex,
    required this.onNavigationTap,
    required this.body,
    this.appBar,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.navigationItems,
    this.backgroundColor,
    this.extendBody = false,
    this.resizeToAvoidBottomInset = true,
  });

  /// 기본 네비게이션 아이템 (야구 앱에 맞게 구성)
  static const List<NavigationItem> defaultNavigationItems = [
    NavigationItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
      label: '홈',
    ),
    NavigationItem(
      icon: Icons.people_outline,
      activeIcon: Icons.people,
      label: '동행',
    ),
    NavigationItem(
      icon: Icons.confirmation_number_outlined,
      activeIcon: Icons.confirmation_number,
      label: '티켓',
    ),
    NavigationItem(
      icon: Icons.forum_outlined,
      activeIcon: Icons.forum,
      label: '커뮤니티',
    ),
    NavigationItem(
      icon: Icons.person_outline,
      activeIcon: Icons.person,
      label: '마이',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final items = navigationItems ?? defaultNavigationItems;

    return Scaffold(
      appBar: appBar,
      body: body,
      backgroundColor: backgroundColor ?? AppColorStyles.white,
      extendBody: extendBody,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
      bottomNavigationBar: MainNavigationBar(
        currentIndex: currentIndex,
        onTap: onNavigationTap,
        items: items,
      ),
    );
  }
}

/// IndexedStack을 사용하여 페이지 상태를 유지하는 MainScaffold
///
/// 사용 예시:
/// ```dart
/// MainScaffoldWithPages(
///   currentIndex: _currentIndex,
///   onNavigationTap: (index) => setState(() => _currentIndex = index),
///   pages: [
///     HomeScreen(),
///     CompanionScreen(),
///     TicketScreen(),
///     CommunityScreen(),
///     ProfileScreen(),
///   ],
/// )
/// ```
class MainScaffoldWithPages extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onNavigationTap;
  final List<Widget> pages;
  final List<NavigationItem>? navigationItems;
  final Color? backgroundColor;

  const MainScaffoldWithPages({
    super.key,
    required this.currentIndex,
    required this.onNavigationTap,
    required this.pages,
    this.navigationItems,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final items = navigationItems ?? MainScaffold.defaultNavigationItems;

    assert(
      pages.length == items.length,
      'pages.length (${pages.length}) must equal navigationItems.length (${items.length})',
    );

    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
      backgroundColor: backgroundColor ?? AppColorStyles.white,
      bottomNavigationBar: MainNavigationBar(
        currentIndex: currentIndex,
        onTap: onNavigationTap,
        items: items,
      ),
    );
  }
}

/// GoRouter Shell Route와 함께 사용하는 Navigation Shell
///
/// go_router의 ShellRoute와 함께 사용:
/// ```dart
/// ShellRoute(
///   builder: (context, state, child) {
///     return NavigationShell(
///       currentPath: state.uri.path,
///       child: child,
///     );
///   },
///   routes: [...],
/// )
/// ```
class NavigationShell extends StatelessWidget {
  final String currentPath;
  final Widget child;
  final List<NavigationItem>? navigationItems;
  final Map<int, String>? indexToPath;
  final void Function(BuildContext context, int index)? onTap;

  const NavigationShell({
    super.key,
    required this.currentPath,
    required this.child,
    this.navigationItems,
    this.indexToPath,
    this.onTap,
  });

  /// 기본 경로 매핑
  static const Map<int, String> defaultIndexToPath = {
    0: '/home',
    1: '/companion',
    2: '/ticket',
    3: '/community',
    4: '/profile',
  };

  int _getCurrentIndex() {
    final paths = indexToPath ?? defaultIndexToPath;
    for (final entry in paths.entries) {
      if (currentPath.startsWith(entry.value)) {
        return entry.key;
      }
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final items = navigationItems ?? MainScaffold.defaultNavigationItems;
    final currentIndex = _getCurrentIndex();

    return Scaffold(
      body: child,
      backgroundColor: AppColorStyles.white,
      bottomNavigationBar: MainNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          if (onTap != null) {
            onTap!(context, index);
          }
        },
        items: items,
      ),
    );
  }
}
