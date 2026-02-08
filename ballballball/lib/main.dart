import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'core/services/fcm_service.dart';
import 'firebase_options.dart';

import 'core/auth/auth_provider.dart';
import 'core/auth/auth_state.dart';
import 'features/auth/presentation/login/login_screen.dart';
import 'features/community/presentation/community_list/community_list_screen.dart';
import 'features/companion/presentation/companion_list/companion_list_screen.dart';
import 'features/home/presentation/screen/home_screen.dart';
import 'features/indoor_ar/presentation/screen/indoor_ar_screen.dart';
import 'features/ticket/presentation/screen/ticket_list_screen.dart';
import 'features/notification/presentation/provider/notification_list_provider.dart';
import 'features/notification/presentation/screen/notification_list_screen.dart';
import 'features/menu/presentation/menu/menu_screen.dart';
import 'features/menu/presentation/profile/my_profile_screen.dart';
import 'features/companion/presentation/detail/screen/companion_detail_screen.dart';
import 'features/community/presentation/community_detail/community_detail_screen.dart';
import 'features/home/presentation/screen/balance_game_detail_screen.dart';
import 'shared/widgets/navigation/main_scaffold.dart';


// - iOS/Android 모두를 위해 @pragma 권장
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // 백그라운드 isolate에서 Firebase 초기화 필요
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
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
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();

    // ✅ 포그라운드 알림 수신
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _handleForegroundMessage(message);
    });

    // ✅ 알림 탭 처리 (백그라운드 상태 → 앱 열기)
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _handleNotificationTap(message);
    });

    // ✅ 토큰 갱신 대응 (로그인 상태일 때만 등록)
    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
      final isLoggedIn = ref.read(authNotifierProvider).valueOrNull?.isLoggedIn ?? false;
      if (isLoggedIn) {
        await ref.read(fcmServiceProvider).registerFcmToken(newToken);
      }
    });

    // ✅ 앱이 종료 상태에서 알림 탭으로 열린 경우 처리
    _checkInitialMessage();
  }

  /// 앱 종료 상태에서 알림으로 열린 경우
  Future<void> _checkInitialMessage() async {
    final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      _handleNotificationTap(initialMessage);
    }
  }

  /// 포그라운드 메시지 처리 (인앱 알림)
  void _handleForegroundMessage(RemoteMessage message) {
    // 알림 목록 및 읽지 않은 알림 수 강제 새로고침
    ref.invalidate(unreadNotificationCountProvider);
    // notifier가 존재하면 refresh 호출
    try {
      ref.read(notificationListNotifierProvider.notifier).refresh();
    } catch (_) {
      // provider가 아직 초기화되지 않은 경우 무시
      ref.invalidate(notificationListNotifierProvider);
    }

    // 인앱 알림 스낵바 표시
    final notification = message.notification;
    if (notification != null) {
      final context = _navigatorKey.currentContext;
      if (context != null) {
        _showInAppNotification(context, message);
      }
    }
  }

  /// 인앱 알림 스낵바 표시
  void _showInAppNotification(BuildContext context, RemoteMessage message) {
    final notification = message.notification;
    if (notification == null) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              notification.title ?? '새 알림',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            if (notification.body != null)
              Text(
                notification.body!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
          ],
        ),
        action: SnackBarAction(
          label: '보기',
          onPressed: () {
            _navigateToNotificationList(context);
          },
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  /// 알림 탭 처리 (네비게이션)
  void _handleNotificationTap(RemoteMessage message) {
    // 알림 목록 갱신
    ref.invalidate(unreadNotificationCountProvider);
    ref.invalidate(notificationListNotifierProvider);

    final context = _navigatorKey.currentContext;
    if (context == null) return;

    final data = message.data;
    final type = data['type'] as String?;
    final referenceId = data['referenceId'] as String?;

    // 타입에 따라 해당 화면으로 이동
    if (type != null && referenceId != null) {
      _navigateByNotificationType(context, type, int.tryParse(referenceId));
    } else {
      // 기본: 알림 목록으로 이동
      _navigateToNotificationList(context);
    }
  }

  /// 타입별 화면 이동
  void _navigateByNotificationType(BuildContext context, String type, int? referenceId) {
    if (referenceId == null) {
      _navigateToNotificationList(context);
      return;
    }

    switch (type) {
      case 'CHAT_MESSAGE':
        // 채팅 알림 -> 동행 상세 화면으로 이동 (채팅은 동행 상세에서 접근)
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => CompanionDetailScreen(companionId: referenceId),
          ),
        );
        break;
      case 'COMPANION_APPLY':
      case 'COMPANION_APPROVED':
      case 'COMPANION_ENDED':
        // 동행 상세 화면으로 이동
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => CompanionDetailScreen(companionId: referenceId),
          ),
        );
        break;
      case 'COMMUNITY_COMMENT':
      case 'COMMUNITY_REACTION':
        // 게시글 상세 화면으로 이동
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => CommunityDetailScreen(postId: referenceId),
          ),
        );
        break;
      case 'BALANCE_RESULT':
        // 밸런스 결과 화면으로 이동
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => BalanceGameDetailScreen(postId: referenceId),
          ),
        );
        break;
      default:
        _navigateToNotificationList(context);
    }
  }

  /// 알림 목록 화면으로 이동
  void _navigateToNotificationList(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const NotificationListScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);

    // 로그아웃 감지 → 스택을 첫 화면(home=LoginScreen)으로 초기화
    ref.listen<AsyncValue<AuthState>>(authNotifierProvider, (prev, next) {
      final wasLoggedIn = prev?.valueOrNull?.isLoggedIn ?? false;
      final isNowLoggedIn = next.valueOrNull?.isLoggedIn ?? false;
      if (wasLoggedIn && !isNowLoggedIn) {
        _navigatorKey.currentState?.popUntil((route) => route.isFirst);
      }
    });

    return MaterialApp(
      navigatorKey: _navigatorKey,
      debugShowCheckedModeBanner: false,
      title: 'BallBallBall',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routes: {
        '/indoor-ar': (_) => const IndoorArScreen(),
      },
      home: authState.when(
        loading: () => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
        error: (_, _) => const LoginScreen(),
        data: (auth) {
          if (!auth.isLoggedIn) return const LoginScreen();
          if (auth.signupCompleted == false) return const LoginScreen();
          return const MyApp();
        },
      ),
    );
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
    TicketListScreen(),
    CommunityListScreen(),
    MyProfileScreen(),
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
