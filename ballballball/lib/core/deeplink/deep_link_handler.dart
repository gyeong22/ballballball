import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';

class NaverAuthCallback {
  final String accessToken;
  final String refreshToken;
  final String? userId;
  final String? role;
  final bool? isNewUser;
  final bool? signupCompleted;

  const NaverAuthCallback({
    required this.accessToken,
    required this.refreshToken,
    this.userId,
    this.role,
    this.isNewUser,
    this.signupCompleted,
  });
}

class KakaoAuthCallback {
  final String accessToken;
  final String refreshToken;
  final String? userId;
  final String? role;
  final bool? isNewUser;
  final bool? signupCompleted;

  const KakaoAuthCallback({
    required this.accessToken,
    required this.refreshToken,
    this.userId,
    this.role,
    this.isNewUser,
    this.signupCompleted,
  });
}

class DeepLinkHandler {
  final AppLinks _appLinks = AppLinks();

  final _naverAuthCallbackController =
      StreamController<NaverAuthCallback>.broadcast();
  final _kakaoAuthCallbackController =
      StreamController<KakaoAuthCallback>.broadcast();

  Stream<NaverAuthCallback> get naverAuthCallbackStream =>
      _naverAuthCallbackController.stream;
  Stream<KakaoAuthCallback> get kakaoAuthCallbackStream =>
      _kakaoAuthCallbackController.stream;

  StreamSubscription<Uri>? _linkSubscription;

  Future<void> init() async {
    // Handle link when app is started from terminated state
    final initialLink = await _appLinks.getInitialLink();
    if (initialLink != null) {
      _handleDeepLink(initialLink);
    }

    // Handle links when app is in foreground/background
    _linkSubscription = _appLinks.uriLinkStream.listen(
      _handleDeepLink,
      onError: (err) {
        debugPrint('DeepLinkHandler error: $err');
      },
    );
  }

  void _handleDeepLink(Uri uri) {
    debugPrint('DeepLink received: $uri');

    // ballballball://auth/naver/callback?accessToken=xxx&refreshToken=xxx&userId=1&role=USER
    // ballballball://auth/kakao/callback?accessToken=xxx&refreshToken=xxx&userId=1&role=USER
    if (uri.scheme == 'ballballball' && uri.host == 'auth') {
      final pathSegments = uri.pathSegments;
      if (pathSegments.length >= 2 && pathSegments[1] == 'callback') {
        final provider = pathSegments[0];
        final accessToken = uri.queryParameters['accessToken'];
        final refreshToken = uri.queryParameters['refreshToken'];
        final userId = uri.queryParameters['userId'];
        final role = uri.queryParameters['role'];
        final isNewUserStr = uri.queryParameters['isNewUser'];
        final signupCompletedStr = uri.queryParameters['signupCompleted'];

        // Parse boolean values
        bool? isNewUser;
        if (isNewUserStr != null) {
          isNewUser = isNewUserStr.toLowerCase() == 'true';
        }
        bool? signupCompleted;
        if (signupCompletedStr != null) {
          signupCompleted = signupCompletedStr.toLowerCase() == 'true';
        }

        if (accessToken != null && refreshToken != null) {
          if (provider == 'naver') {
            _naverAuthCallbackController.add(
              NaverAuthCallback(
                accessToken: accessToken,
                refreshToken: refreshToken,
                userId: userId,
                role: role,
                isNewUser: isNewUser,
                signupCompleted: signupCompleted,
              ),
            );
          } else if (provider == 'kakao') {
            _kakaoAuthCallbackController.add(
              KakaoAuthCallback(
                accessToken: accessToken,
                refreshToken: refreshToken,
                userId: userId,
                role: role,
                isNewUser: isNewUser,
                signupCompleted: signupCompleted,
              ),
            );
          }
        }
      }
    }
  }

  void dispose() {
    _linkSubscription?.cancel();
    _naverAuthCallbackController.close();
    _kakaoAuthCallbackController.close();
  }
}
