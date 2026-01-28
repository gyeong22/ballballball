import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';

class NaverAuthCallback {
  final String code;
  final String state;

  const NaverAuthCallback({required this.code, required this.state});
}

class KakaoAuthCallback {
  final String code;
  final String state;

  const KakaoAuthCallback({required this.code, required this.state});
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

    // ballballball://auth/naver/callback?code=xxx&state=xxx
    // ballballball://auth/kakao/callback?code=xxx&state=xxx
    if (uri.scheme == 'ballballball' && uri.host == 'auth') {
      final pathSegments = uri.pathSegments;
      if (pathSegments.length >= 2 && pathSegments[1] == 'callback') {
        final provider = pathSegments[0];
        final code = uri.queryParameters['code'];
        final state = uri.queryParameters['state'];

        if (code != null && state != null) {
          if (provider == 'naver') {
            _naverAuthCallbackController.add(
              NaverAuthCallback(code: code, state: state),
            );
          } else if (provider == 'kakao') {
            _kakaoAuthCallbackController.add(
              KakaoAuthCallback(code: code, state: state),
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
