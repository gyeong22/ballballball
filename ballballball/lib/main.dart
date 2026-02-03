import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'core/auth/auth_provider.dart';
import 'features/auth/presentation/login/login_screen.dart';
import 'features/companion/presentation/companion_list/companion_list_screen.dart';
import 'features/community/presentation/community_list/community_list_screen.dart';
import 'features/home/presentation/screen/home_screen.dart';
import 'shared/widgets/navigation/main_scaffold.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Firebase 초기화 (필수)
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    const ProviderScope(
      child: App(),
    ),
  );
}

/// ✅ MaterialApp은 앱 전체에서 1개만 두는 게 정석입니다.
class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: 아래 "로그인 여부 판단"은 프로젝트의 auth state 구조에 맞게 바꿔주세요.
    // 예시 1) authNotifierProvider 상태에 isLoggedIn이 있다면:
    // final authState = ref.watch(authNotifierProvider);
    // final isLoggedIn = authState.isLoggedIn;

    // 예시 2) 토큰 기반이면:
    final authState = ref.watch(authNotifierProvider);

    // ⚠️ 여기 부분은 프로젝트 상태 모델에 따라 컴파일이 달라질 수 있습니다.
    // 아래는 "액세스 토큰이 있으면 로그인"이라는 가장 흔한 패턴의 예시입니다.
    // 만약 authState에 accessToken이 없다면, 해당 필드명에 맞게 수정하세요.
    final bool isLoggedIn = _isLoggedInFromAuthState(authState);

    return MaterialApp(
      title: 'BallBallBall',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: isLoggedIn ? const MyApp() : const LoginScreen(),
    );
  }

  /// ✅ authState 구조가 확실치 않아서, 여기만 프로젝트에 맞게 수정하시면 됩니다.
  bool _isLoggedInFromAuthState(dynamic authState) {
    // 1) authState.isLoggedIn 같은 bool이 있으면 그걸 쓰는 게 가장 좋습니다.
    try {
      final v = authState.isLoggedIn;
      if (v is bool) return v;
    } catch (_) {}

    // 2) 토큰이 있으면 로그인으로 치는 방식 (필드명이 다르면 바꾸세요)
    try {
      final token = authState.accessToken;
      return token != null && token.toString().isNotEmpty;
    } catch (_) {}

    // 3) 어떤 것도 없으면 기본 false
    return false;
  }
}

/// ✅ 하단 네비게이션 + pages는 여기서 관리 (pages는 그대로 사용 가능)
class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  int _currentIndex = 0;

  // ✅ pages는 그대로 두시면 됩니다.
  final List<Widget> pages = const [
    HomeScreen(), // 0
    CompanionListScreen(), // 1
    Center(child: Text('Ticket Screen')), // 2
    CommunityListScreen(), // 3
    Center(child: Text('My Page Screen')), // 4
  ];

  @override
  Widget build(BuildContext context) {
    return MainScaffoldWithPages(
      currentIndex: _currentIndex,
      onNavigationTap: (index) {
        setState(() => _currentIndex = index);
      },
      pages: pages,
    );
  }
}
