import 'package:flutter/material.dart';
import '../../../core/theme/app_color_styles.dart';
import 'main_navigation_bar.dart';
import 'package:flutter/widget_previews.dart';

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

    ),
    NavigationItem(
      icon: Icons.people_outline,
      activeIcon: Icons.people,

    ),
    NavigationItem(
      icon: Icons.confirmation_number_outlined,
      activeIcon: Icons.confirmation_number,

    ),
    NavigationItem(
      icon: Icons.forum_outlined,
      activeIcon: Icons.forum,

    ),
    NavigationItem(
      icon: Icons.person_outline,
      activeIcon: Icons.menu,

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


// ============= Preview 함수들 =============

/// 기본 MainNavigationBar - 첫 번째 탭 선택
@Preview(name: 'Navigation Bar - Home Selected')
Widget previewNavigationBarHome() {
  return MaterialApp(
    home: Scaffold(
      body: const Center(child: Text('홈 화면')),
      bottomNavigationBar: MainNavigationBar(
        currentIndex: 0,
        onTap: (index) {},
        items: const [
          NavigationItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
          ),
          NavigationItem(
            icon: Icons.people_outline,
            activeIcon: Icons.people,
          ),
          NavigationItem(
            icon: Icons.confirmation_number_outlined,
            activeIcon: Icons.confirmation_number,
          ),
          NavigationItem(
            icon: Icons.forum_outlined,
            activeIcon: Icons.forum,
          ),
          NavigationItem(
            icon: Icons.person_outline,
            activeIcon: Icons.menu,
          ),
        ],
      ),
    ),
  );
}

/// 두 번째 탭 선택 (동행)
@Preview(name: 'Navigation Bar - Companion Selected')
Widget previewNavigationBarCompanion() {
  return MaterialApp(
    home: Scaffold(
      body: const Center(child: Text('동행 화면')),
      bottomNavigationBar: MainNavigationBar(
        currentIndex: 1,
        onTap: (index) {},
        items: const [
          NavigationItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
          ),
          NavigationItem(
            icon: Icons.people_outline,
            activeIcon: Icons.people,
          ),
          NavigationItem(
            icon: Icons.confirmation_number_outlined,
            activeIcon: Icons.confirmation_number,
          ),
          NavigationItem(
            icon: Icons.forum_outlined,
            activeIcon: Icons.forum,
          ),
          NavigationItem(
            icon: Icons.person_outline,
            activeIcon: Icons.menu,
          ),
        ],
      ),
    ),
  );
}

/// 세 번째 탭 선택 (티켓)
@Preview(name: 'Navigation Bar - Ticket Selected')
Widget previewNavigationBarTicket() {
  return MaterialApp(
    home: Scaffold(
      body: const Center(child: Text('티켓 화면')),
      bottomNavigationBar: MainNavigationBar(
        currentIndex: 2,
        onTap: (index) {},
        items: const [
          NavigationItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
          ),
          NavigationItem(
            icon: Icons.people_outline,
            activeIcon: Icons.people,
          ),
          NavigationItem(
            icon: Icons.confirmation_number_outlined,
            activeIcon: Icons.confirmation_number,
          ),
          NavigationItem(
            icon: Icons.forum_outlined,
            activeIcon: Icons.forum,
          ),
          NavigationItem(
            icon: Icons.person_outline,
            activeIcon: Icons.menu,
          ),
        ],
      ),
    ),
  );
}

/// 네 번째 탭 선택 (커뮤니티)
@Preview(name: 'Navigation Bar - Community Selected')
Widget previewNavigationBarCommunity() {
  return MaterialApp(
    home: Scaffold(
      body: const Center(child: Text('커뮤니티 화면')),
      bottomNavigationBar: MainNavigationBar(
        currentIndex: 3,
        onTap: (index) {},
        items: const [
          NavigationItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
          ),
          NavigationItem(
            icon: Icons.people_outline,
            activeIcon: Icons.people,
          ),
          NavigationItem(
            icon: Icons.confirmation_number_outlined,
            activeIcon: Icons.confirmation_number,
          ),
          NavigationItem(
            icon: Icons.forum_outlined,
            activeIcon: Icons.forum,
          ),
          NavigationItem(
            icon: Icons.person_outline,
            activeIcon: Icons.menu,
          ),
        ],
      ),
    ),
  );
}

/// 다섯 번째 탭 선택 (마이)
@Preview(name: 'Navigation Bar - My Page Selected')
Widget previewNavigationBarMyPage() {
  return MaterialApp(
    home: Scaffold(
      body: const Center(child: Text('마이 화면')),
      bottomNavigationBar: MainNavigationBar(
        currentIndex: 4,
        onTap: (index) {},
        items: const [
          NavigationItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
          ),
          NavigationItem(
            icon: Icons.people_outline,
            activeIcon: Icons.people,
          ),
          NavigationItem(
            icon: Icons.confirmation_number_outlined,
            activeIcon: Icons.confirmation_number,
          ),
          NavigationItem(
            icon: Icons.forum_outlined,
            activeIcon: Icons.forum,
          ),
          NavigationItem(
            icon: Icons.person_outline,
            activeIcon: Icons.menu,
          ),
        ],
      ),
    ),
  );
}

/// 커스텀 색상 NavigationBar
@Preview(name: 'Custom Color Navigation Bar')
Widget previewCustomColorNavigationBar() {
  return MaterialApp(
    home: Scaffold(
      body: const Center(child: Text('커스텀 색상')),
      bottomNavigationBar: MainNavigationBar(
        currentIndex: 0,
        onTap: (index) {},
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        items: const [
          NavigationItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
          ),
          NavigationItem(
            icon: Icons.people_outline,
            activeIcon: Icons.people,
          ),
          NavigationItem(
            icon: Icons.confirmation_number_outlined,
            activeIcon: Icons.confirmation_number,
          ),
          NavigationItem(
            icon: Icons.forum_outlined,
            activeIcon: Icons.forum,
          ),
          NavigationItem(
            icon: Icons.person_outline,
            activeIcon: Icons.menu,
          ),
        ],
      ),
    ),
  );
}

/// 3개 아이템만 있는 NavigationBar
@Preview(name: 'Navigation Bar - 3 Items')
Widget previewNavigationBar3Items() {
  return MaterialApp(
    home: Scaffold(
      body: const Center(child: Text('3개 아이템')),
      bottomNavigationBar: MainNavigationBar(
        currentIndex: 0,
        onTap: (index) {},
        items: const [
          NavigationItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
          ),
          NavigationItem(
            icon: Icons.search_outlined,
            activeIcon: Icons.search,
          ),
          NavigationItem(
            icon: Icons.person_outline,
            activeIcon: Icons.person,
          ),
        ],
      ),
    ),
  );
}

/// 4개 아이템만 있는 NavigationBar
@Preview(name: 'Navigation Bar - 4 Items')
Widget previewNavigationBar4Items() {
  return MaterialApp(
    home: Scaffold(
      body: const Center(child: Text('4개 아이템')),
      bottomNavigationBar: MainNavigationBar(
        currentIndex: 1,
        onTap: (index) {},
        items: const [
          NavigationItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
          ),
          NavigationItem(
            icon: Icons.explore_outlined,
            activeIcon: Icons.explore,
          ),
          NavigationItem(
            icon: Icons.favorite_outline,
            activeIcon: Icons.favorite,
          ),
          NavigationItem(
            icon: Icons.person_outline,
            activeIcon: Icons.person,
          ),
        ],
      ),
    ),
  );
}

/// Material 3 스타일 NavigationBar
@Preview(name: 'Material 3 Navigation Bar')
Widget previewMaterial3NavigationBar() {
  return MaterialApp(
    home: Scaffold(
      body: const Center(child: Text('Material 3 스타일')),
      bottomNavigationBar: MainNavigationBar3(
        currentIndex: 0,
        onTap: (index) {},
        items: const [
          NavigationItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
          ),
          NavigationItem(
            icon: Icons.people_outline,
            activeIcon: Icons.people,
          ),
          NavigationItem(
            icon: Icons.confirmation_number_outlined,
            activeIcon: Icons.confirmation_number,
          ),
          NavigationItem(
            icon: Icons.forum_outlined,
            activeIcon: Icons.forum,
          ),
          NavigationItem(
            icon: Icons.person_outline,
            activeIcon: Icons.menu,
          ),
        ],
      ),
    ),
  );
}

/// Material 3 NavigationBar - 두 번째 탭 선택
@Preview(name: 'Material 3 - Second Tab')
Widget previewMaterial3SecondTab() {
  return MaterialApp(
    home: Scaffold(
      body: const Center(child: Text('Material 3 - 두 번째 탭')),
      bottomNavigationBar: MainNavigationBar3(
        currentIndex: 1,
        onTap: (index) {},
        items: const [
          NavigationItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
          ),
          NavigationItem(
            icon: Icons.people_outline,
            activeIcon: Icons.people,
          ),
          NavigationItem(
            icon: Icons.confirmation_number_outlined,
            activeIcon: Icons.confirmation_number,
          ),
          NavigationItem(
            icon: Icons.forum_outlined,
            activeIcon: Icons.forum,
          ),
          NavigationItem(
            icon: Icons.person_outline,
            activeIcon: Icons.menu,
          ),
        ],
      ),
    ),
  );
}

/// 다양한 배경색
@Preview(name: 'Different Background Colors')
Widget previewDifferentBackgrounds() {
  return MaterialApp(
    home: Scaffold(
      body: Column(
        children: [
          const Expanded(
            child: Center(child: Text('다양한 배경색')),
          ),
          MainNavigationBar(
            currentIndex: 0,
            onTap: (index) {},
            backgroundColor: Colors.grey.shade900,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.grey.shade400,
            items: const [
              NavigationItem(
                icon: Icons.home_outlined,
                activeIcon: Icons.home,
              ),
              NavigationItem(
                icon: Icons.people_outline,
                activeIcon: Icons.people,
              ),
              NavigationItem(
                icon: Icons.confirmation_number_outlined,
                activeIcon: Icons.confirmation_number,
              ),
              NavigationItem(
                icon: Icons.forum_outlined,
                activeIcon: Icons.forum,
              ),
              NavigationItem(
                icon: Icons.person_outline,
                activeIcon: Icons.menu,
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

/// 인터랙티브 NavigationBar (탭 전환 가능)
@Preview(name: 'Interactive Navigation Bar')
Widget previewInteractiveNavigationBar() {
  return const MaterialApp(
    home: _InteractiveNavigationDemo(),
  );
}

class _InteractiveNavigationDemo extends StatefulWidget {
  const _InteractiveNavigationDemo();

  @override
  State<_InteractiveNavigationDemo> createState() => _InteractiveNavigationDemoState();
}

class _InteractiveNavigationDemoState extends State<_InteractiveNavigationDemo> {
  int _currentIndex = 0;

  final List<String> _pages = ['홈', '동행', '티켓', '커뮤니티', '마이'];
  final List<IconData> _icons = [
    Icons.home,
    Icons.people,
    Icons.confirmation_number,
    Icons.forum,
    Icons.menu,
  ];
  final List<Color> _colors = [
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.pink,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: _colors[_currentIndex].withValues(alpha: 0.1),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _icons[_currentIndex],
                size: 80,
                color: _colors[_currentIndex],
              ),
              const SizedBox(height: 16),
              Text(
                _pages[_currentIndex],
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: _colors[_currentIndex],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '현재 탭: ${_currentIndex + 1}',
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: MainNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          NavigationItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
          ),
          NavigationItem(
            icon: Icons.people_outline,
            activeIcon: Icons.people,
          ),
          NavigationItem(
            icon: Icons.confirmation_number_outlined,
            activeIcon: Icons.confirmation_number,
          ),
          NavigationItem(
            icon: Icons.forum_outlined,
            activeIcon: Icons.forum,
          ),
          NavigationItem(
            icon: Icons.person_outline,
            activeIcon: Icons.menu,
          ),
        ],
      ),
    );
  }
}

/// 모든 탭 상태 비교
@Preview(name: 'All Tab States')
Widget previewAllTabStates() {
  return MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: const Text('모든 탭 상태'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: List.generate(5, (index) {
            return Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: MainNavigationBar(
                currentIndex: index,
                onTap: (_) {},
                items: const [
                  NavigationItem(
                    icon: Icons.home_outlined,
                    activeIcon: Icons.home,
                  ),
                  NavigationItem(
                    icon: Icons.people_outline,
                    activeIcon: Icons.people,
                  ),
                  NavigationItem(
                    icon: Icons.confirmation_number_outlined,
                    activeIcon: Icons.confirmation_number,
                  ),
                  NavigationItem(
                    icon: Icons.forum_outlined,
                    activeIcon: Icons.forum,
                  ),
                  NavigationItem(
                    icon: Icons.person_outline,
                    activeIcon: Icons.menu,
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    ),
  );
}