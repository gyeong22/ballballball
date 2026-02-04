import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod/riverpod.dart';

import '../services/fcm_service.dart';
import 'auth_state.dart';
import 'auth_storage.dart';

final authStorageProvider = Provider<AuthStorage>((ref) {
  const secureStorage = FlutterSecureStorage();
  return AuthStorage(secureStorage);
});

final authNotifierProvider =
AsyncNotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);

class AuthNotifier extends AsyncNotifier<AuthState> {
  @override
  Future<AuthState> build() async {
    final storage = ref.read(authStorageProvider);
    final tokens = await storage.readTokens();
    return AuthState(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken,
    ).withParsedUserId();
  }

  Future<void> setTokens({
    required String? accessToken,
    required String? refreshToken,
  }) async {
    final storage = ref.read(authStorageProvider);
    await storage.saveTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
    state = AsyncData(
      AuthState(
        accessToken: accessToken,
        refreshToken: refreshToken,
      ).withParsedUserId(),
    );
  }

  Future<void> clear() async {
    // FCM 토큰 삭제
    try {
      final fcmToken = await FirebaseMessaging.instance.getToken();
      if (fcmToken != null) {
        await ref.read(fcmServiceProvider).unregisterFcmToken(fcmToken);
      }
      await FirebaseMessaging.instance.deleteToken();
    } catch (_) {
      // FCM 토큰 삭제 실패 시 무시
    }

    final storage = ref.read(authStorageProvider);
    await storage.clearTokens();
    state = const AsyncData(AuthState());
  }

  /// 현재 사용자 ID 가져오기
  int? get currentUserId => state.valueOrNull?.userId;
}
