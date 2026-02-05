import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/auth/auth_provider.dart';
import '../../../../core/providers/dio_provider.dart';
import '../../../../core/services/fcm_service.dart';
import '../../../../core/deeplink/deep_link_handler.dart';
import '../../../../core/deeplink/deep_link_provider.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../main.dart';
import '../../../onboarding/presentation/screen/onboarding_intro_screen.dart';
import '../profile_setup/profile_setup_screen.dart';
import 'login_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  StreamSubscription<NaverAuthCallback>? _naverDeepLinkSubscription;
  StreamSubscription<KakaoAuthCallback>? _kakaoDeepLinkSubscription;

  @override
  void initState() {
    super.initState();
    _initDeepLink();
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

    _kakaoDeepLinkSubscription = handler.kakaoAuthCallbackStream.listen(
      (callback) {
        _handleAuthCallback(
          callback.accessToken,
          callback.refreshToken,
          callback.signupCompleted,
          callback.isNewUser,
          'kakao',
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
    debugPrint('🔵 [$provider Callback] accessToken: $accessToken');
    debugPrint('🔵 [$provider Callback] signupCompleted: $signupCompleted');
    debugPrint('🔵 [$provider Callback] isNewUser: $isNewUser');

    // 토큰 저장
    await ref.read(authNotifierProvider.notifier).setTokens(
          accessToken: accessToken,
          refreshToken: refreshToken,
        );

    // FCM 알림 권한 요청 & 토큰 등록
    try {
      await FirebaseMessaging.instance.requestPermission();
      final fcmToken = await FirebaseMessaging.instance.getToken();
      if (fcmToken != null) {
        await ref.read(fcmServiceProvider).registerFcmToken(fcmToken);
      }
    } catch (_) {
      // FCM 토큰 등록 실패 시 무시
    }

    if (!mounted) return;

    // 화면 전환
    bool shouldGoHome = false;
    bool needsProfileSetup = false;

    try {
      final dio = ref.read(dioProvider);
      final response = await dio.get('/api/v1/users/me');
      final body = response.data;
      if (body is Map && body['data'] is Map) {
        final data = body['data'] as Map;
        final nickname = (data['nickname'] ?? '').toString().trim();
        final favoriteTeam = (data['favoriteTeam'] ?? '').toString().trim();
        if (nickname.isNotEmpty && favoriteTeam.isNotEmpty) {
          shouldGoHome = true;
        } else {
          needsProfileSetup = true;
        }
      }
    } catch (e) {
      debugPrint('failed to fetch /users/me: $e');
    }

    if (!shouldGoHome && signupCompleted == true) {
      shouldGoHome = true;
    }

    // 프로필 설정이 필요한 경우
    if (needsProfileSetup && !shouldGoHome) {
      debugPrint('[$provider] go profile setup (isNewUser: $isNewUser)');
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => ProfileSetupScreen(isNewUser: isNewUser ?? true),
        ),
      );
      return;
    }

    // 신규 사용자인 경우 온보딩 인트로 화면으로 이동
    if (isNewUser == true) {
      debugPrint('[$provider] go onboarding intro (new user)');
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => OnboardingIntroScreen(
            onSkip: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const MyApp()),
                (route) => false,
              );
            },
            onSkipLater: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const MyApp()),
                (route) => false,
              );
            },
          ),
        ),
        (route) => false,
      );
      return;
    }

    // 기존 사용자인 경우 홈으로 이동
    if (shouldGoHome) {
      debugPrint('[$provider] go home');
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const MyApp()),
        (route) => false,
      );
    } else {
      debugPrint('[$provider] go profile setup (isNewUser: $isNewUser)');
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => ProfileSetupScreen(isNewUser: isNewUser ?? true),
        ),
      );
    }
  }

  @override
  void dispose() {
    _naverDeepLinkSubscription?.cancel();
    _kakaoDeepLinkSubscription?.cancel();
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

  Future<void> _handleKakaoLogin() async {
    final url = await ref
        .read(loginNotifierProvider.notifier)
        .fetchKakaoAuthorizeUrl();
    if (!mounted) {
      return;
    }
    if (url == null || url.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('카카오 로그인 URL을 불러오지 못했습니다.')),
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

  @override
  Widget build(BuildContext context) {
    // 로딩 상태 (네이버/카카오 URL 가져올 때)
    final loginState = ref.watch(loginNotifierProvider);

    return Scaffold(
      backgroundColor: AppColorStyles.white,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: SizedBox(
                width: 412,
                height: 917,
                child: Stack(
                  children: [
                    Positioned(
                      left: 94,
                      top: 190,
                      child: SizedBox(
                        width: 219,
                        height: 76,
                        child: Text(
                          '뽈뽈뽈',
                          textAlign: TextAlign.center,
                          style: KBODiaGothicTextStyle.bold(
                            fontSize: 40,
                            color: AppColorStyles.black,
                            height: 1.0,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 170,
                      top: 320,
                      child: Text(
                        '소셜로그인',
                        style: KBODiaGothicTextStyle.light(
                          fontSize: 14,
                          color: const Color(0xFFC7C7CC),
                          height: 1.5,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 380,
                      child: Center(
                        child: SizedBox(
                          width: 180,
                          height: 71,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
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
                              const SizedBox(width: 20),
                              _SocialCircle(
                                backgroundColor: AppColorStyles.white,
                                borderColor: const Color(0xFFF7F7F7),
                                onTap: _handleKakaoLogin,
                                child: const _KakaoBubbleIcon(size: 30),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // 로딩 인디케이터
            if (loginState.maybeWhen(loading: () => true, orElse: () => false))
              Container(
                color: Colors.black.withValues(alpha: 0.3),
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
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

class _KakaoBubbleIcon extends StatelessWidget {
  final double size;

  const _KakaoBubbleIcon({required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _KakaoBubblePainter(),
      ),
    );
  }
}

class _KakaoBubblePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bubblePaint = Paint()..color = AppColorStyles.black;
    final bubbleWidth = size.width * 0.92;
    final bubbleHeight = size.height * 0.78;
    final bubbleRect = Rect.fromCenter(
      center: Offset(size.width * 0.5, size.height * 0.45),
      width: bubbleWidth,
      height: bubbleHeight,
    );

    canvas.drawOval(bubbleRect, bubblePaint);

    final tailPath = Path()
      ..moveTo(
        bubbleRect.left + bubbleWidth * 0.28,
        bubbleRect.bottom - bubbleHeight * 0.02,
      )
      ..lineTo(
        bubbleRect.left + bubbleWidth * 0.16,
        bubbleRect.bottom + bubbleHeight * 0.3,
      )
      ..lineTo(
        bubbleRect.left + bubbleWidth * 0.44,
        bubbleRect.bottom - bubbleHeight * 0.02,
      )
      ..close();
    canvas.drawPath(tailPath, bubblePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
