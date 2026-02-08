import 'dart:async';
import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/auth/auth_provider.dart';
import '../../../../core/services/fcm_service.dart';
import '../../../../core/deeplink/deep_link_handler.dart';
import '../../../../core/deeplink/deep_link_provider.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../main.dart';
import '../profile_setup/profile_setup_screen.dart';
import 'login_provider.dart';
import 'widgets/test_login_button.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  StreamSubscription<NaverAuthCallback>? _naverDeepLinkSubscription;

  @override
  void initState() {
    super.initState();
    _initDeepLink();
    _checkIncompleteSignup();
  }

  /// 이미 로그인됐지만 프로필 미완성인 경우 ProfileSetupScreen으로 이동
  void _checkIncompleteSignup() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final auth = ref.read(authNotifierProvider).valueOrNull;
      if (auth != null && auth.isLoggedIn && auth.signupCompleted == false) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => const ProfileSetupScreen(isNewUser: false),
          ),
        );
      }
    });
  }

  Future<void> _initDeepLink() async {
    final handler = ref.read(deepLinkHandlerProvider);
    await handler.init();

    _naverDeepLinkSubscription = handler.naverAuthCallbackStream.listen(
      (callback) {
        _handleAuthCallback(
          callback.accessToken,
          callback.refreshToken,
          callback.signupCompleted,
          callback.isNewUser,
          'naver',
        );
      },
    );
  }

  Future<void> _handleAuthCallback(
    String accessToken,
    String refreshToken,
    bool? signupCompleted,
    bool? isNewUser,
    String provider,
  ) async {
    debugPrint('🔵 [$provider] signupCompleted=$signupCompleted, isNewUser=$isNewUser');

    // 1. 토큰을 스토리지에만 저장
    //    setTokens()는 Riverpod 상태도 바꿔 App 위젯이 즉시 MyApp으로 전환되는 문제가 있음
    //    → 상태 변경 없이 스토리지만 먼저 저장하고, navigation 완료 후 상태 업데이트
    await ref.read(authStorageProvider).saveTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );

    // 2. FCM 알림 권한 요청 & 토큰 등록 (토큰이 스토리지에 있으므로 API 인증 가능)
    try {
      await FirebaseMessaging.instance.requestPermission();
      final fcmToken = await FirebaseMessaging.instance.getToken();
      if (fcmToken != null) {
        await ref.read(fcmServiceProvider).registerFcmToken(fcmToken);
      }
    } catch (_) {}

    if (!mounted) return;

    // 3. signupCompleted 결정: 딥링크 파라미터 → JWT 파싱 fallback
    final effectiveSignupCompleted = signupCompleted ?? _parseSignupCompleted(accessToken);
    debugPrint('[$provider] effectiveSignupCompleted=$effectiveSignupCompleted');

    // 4. 화면 이동 (App 위젯은 아직 LoginScreen 상태이므로 mounted 유지)
    if (effectiveSignupCompleted == true) {
      debugPrint('[$provider] → home');
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const MyApp()),
        (route) => false,
      );
    } else {
      debugPrint('[$provider] → profile setup (isNewUser=$isNewUser)');
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => ProfileSetupScreen(isNewUser: isNewUser ?? true),
        ),
      );
    }

    // 5. navigation 완료 후 Riverpod 상태 업데이트 (App 위젯이 MyApp으로 바뀌어도 이미 이동됨)
    await ref.read(authNotifierProvider.notifier).setTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }

  /// JWT payload에서 signupCompleted 파싱
  bool? _parseSignupCompleted(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;
      final payload = utf8.decode(base64Url.decode(base64Url.normalize(parts[1])));
      final map = jsonDecode(payload) as Map<String, dynamic>;
      return map['signupCompleted'] as bool?;
    } catch (_) {
      return null;
    }
  }

  @override
  void dispose() {
    _naverDeepLinkSubscription?.cancel();
    super.dispose();
  }

  Future<void> _handleNaverLogin() async {
    final url = await ref
        .read(loginNotifierProvider.notifier)
        .fetchNaverAuthorizeUrl();
    if (!mounted) {
      return;
    }
    if (url == null || url.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('네이버 로그인 URL을 불러오지 못했습니다.')),
      );
      return;
    }
    final uri = Uri.tryParse(url);
    if (uri == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('유효하지 않은 URL입니다.')),
      );
      return;
    }
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('브라우저를 열 수 없습니다.')),
      );
    }
  }

  /// 테스트용 로그인 핸들러 (개발용)
  Future<void> _handleTestLogin() async {
    final result = await ref
        .read(loginNotifierProvider.notifier)
        .testLogin(key: 'admin');

    if (!mounted) return;

    if (result == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('테스트 로그인에 실패했습니다.')),
      );
      return;
    }

    // 테스트 로그인 성공 처리 (네이버 로그인과 동일한 로직)
    _handleAuthCallback(
      result.accessToken ?? '',
      result.refreshToken ?? '',
      result.signupCompleted,
      result.isNewUser,
      'test',
    );
  }

  @override
  Widget build(BuildContext context) {
    final loginState = ref.watch(loginNotifierProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: 200,
              bottom: 0,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(32),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x1A000000),
                      blurRadius: 16,
                      offset: Offset(0, -4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 40),
                    Image.asset(
                      'assets/images/app_logo.png',
                      width: 280,
                    ),
                    const SizedBox(height: 54),
                    Text(
                      '소셜로그인',
                      style: KBODiaGothicTextStyle.light(
                        fontSize: 14,
                        color: const Color(0xFFC7C7CC),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _SocialCircle(
                      backgroundColor: AppColorStyles.white,
                      borderColor: const Color(0xFFF5F5F5),
                      onTap: _handleNaverLogin,
                      child: const Text(
                        'N',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF03C75A),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Image.asset(
                  'assets/images/ball_login.png',
                  width: 280,
                ),
              ),
            ),
            if (loginState.maybeWhen(loading: () => true, orElse: () => false))
              Container(
                color: Colors.black.withValues(alpha: 0.3),
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
            // 테스트용 로그인 버튼 (개발용 - 나중에 삭제 가능)
            Positioned(
              left: 0,
              right: 0,
              bottom: 80,
              child: TestLoginButton(onPressed: _handleTestLogin),
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialCircle extends StatelessWidget {
  final Color backgroundColor;
  final Color borderColor;
  final Widget child;
  final VoidCallback? onTap;

  const _SocialCircle({
    required this.backgroundColor,
    required this.borderColor,
    required this.child,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
          border: Border.all(color: borderColor),
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}
