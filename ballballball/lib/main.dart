import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'firebase_options.dart';

import 'core/auth/auth_provider.dart';
import 'features/auth/presentation/login/login_screen.dart';
import 'features/community/presentation/community_list/community_list_screen.dart';
import 'features/companion/presentation/companion_list/companion_list_screen.dart';
import 'features/home/presentation/screen/home_screen.dart';
import 'features/menu/presentation/menu/menu_screen.dart';
import 'shared/widgets/navigation/main_scaffold.dart';

// ✅ 백그라운드 메시지 핸들러 (반드시 main() 밖 top-level)
// - iOS/Android 모두를 위해 @pragma 권장
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // 백그라운드 isolate에서 Firebase 초기화 필요
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // TODO: 백그라운드에서 처리할 로직(로그 등)
  // message.data / message.notification 확인 가능
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Firebase 초기화 (필수)
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // ✅ 백그라운드 메시지 등록 (Firebase initialize 이후에)
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  runApp(
    const ProviderScope(
      child: App(),
    ),
  );
}

/// ✅ MaterialApp은 앱 전체에서 1개만
class App extends ConsumerStatefulWidget {
  const App({super.key});

  @override
  ConsumerState<App> createState() => _AppState();
}

class _AppState extends ConsumerState<App> {
  @override
  void initState() {
    super.initState();

    // ✅ 포그라운드 알림 수신
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      // TODO: 인앱 알림 UI (스낵바/다이얼로그 등)
      // message.notification?.title / body, message.data 확인
    });

    // ✅ 알림 탭 처리 (백그라운드 상태 → 앱 열기)
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      // TODO: message.data 기반 네비게이션 처리
      // 예: final type = message.data['type'];
      //     final id = message.data['referenceId'];
    });

    // ✅ 토큰 갱신 대응 (재로그인/토큰 만료와 별개로 발생 가능)
    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
      // TODO: 백엔드에 재등록
      // dio.post('/api/v1/notifications/fcm-token', data: {'token': newToken});
    });
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);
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

  bool _isLoggedInFromAuthState(dynamic authState) {
    try {
      final v = authState.isLoggedIn;
      if (v is bool) return v;
    } catch (_) {}

    try {
      final token = authState.accessToken;
      return token != null && token.toString().isNotEmpty;
    } catch (_) {}

    return false;
  }
}

/// ✅ 하단 네비게이션 + pages
class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  int _currentIndex = 0;

  final List<Widget> pages = const [
    HomeScreen(),
    CompanionListScreen(),
    Center(child: Text('Ticket Screen')),
    CommunityListScreen(),
    MenuScreen(),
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
