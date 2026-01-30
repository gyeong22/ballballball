import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/auth/auth_provider.dart';
import 'features/auth/presentation/login/login_screen.dart';
import 'features/companion/presentation/companion_list/companion_list_screen.dart';
import 'features/community/presentation/community_list/community_list_screen.dart';
import 'shared/widgets/navigation/main_scaffold.dart'; // Import MainScaffold

void main() {
  runApp(
    const ProviderScope(
      child: App(),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BallBallBall',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  int _currentIndex = 0;
  final bool _initialized = false;

  @override
  void initState() {
    super.initState();
    // initState에서는 ref를 바로 사용할 수 없으므로 다음 프레임에서 실행
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // _initTestToken();
    });
  }

  // Future<void> _initTestToken() async {
    // 개발/테스트용: 앱 시작 시 테스트 토큰 자동 저장
    // TODO: 프로덕션에서는 이 코드를 제거하세요
  //   const String? testAccessToken = String.fromEnvironment('TEST_ACCESS_TOKEN');
  //   const testRefreshToken = 'test_refresh_token_for_development';

  //   await ref.read(authNotifierProvider.notifier).setTokens(
  //     accessToken: testAccessToken,
  //     refreshToken: testRefreshToken,
  //   );

  //   print('🔐 [DEV] Test token saved automatically');
  //   if (mounted) {
  //     setState(() {
  //       _initialized = true;
  //     });
  //   }
  // }

  final List<Widget> pages = [
    // TODO: Add actual screens for each navigation item
    const Center(child: Text('Home Screen')), // Index 0
    const CompanionListScreen(), // Index 1: Companion List Screen
    const Center(child: Text('Ticket Screen')), // Index 2
    const CommunityListScreen(), // Index 3: Community List Screen
    const Center(child: Text('My Page Screen')), // Index 4
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BallBallBall',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: MainScaffoldWithPages(
        currentIndex: _currentIndex,
        onNavigationTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        pages: pages,
      ),
    );
  }
}