import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod/riverpod.dart';

import '../providers/dio_provider.dart';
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
    final storedSignupCompleted = await storage.readSignupCompleted();
    return AuthState(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken,
    ).withParsedUserId(
      signupCompletedOverride: storedSignupCompleted == true ? true : null,
    );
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
    final storedSignupCompleted = await storage.readSignupCompleted();
    state = AsyncData(
      AuthState(
        accessToken: accessToken,
        refreshToken: refreshToken,
      ).withParsedUserId(
        signupCompletedOverride: storedSignupCompleted == true ? true : null,
      ),
    );
  }

  /// 프로필 설정 완료 후 signupCompleted 상태 업데이트
  Future<void> markSignupCompleted() async {
    await ref.read(authStorageProvider).saveSignupCompleted(true);
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(AuthState(
      accessToken: current.accessToken,
      refreshToken: current.refreshToken,
      userId: current.userId,
      companionSurveyCompleted: current.companionSurveyCompleted,
      signupCompleted: true,
    ));
  }

  /// 로그아웃 (API 호출 + 토큰 삭제)
  Future<void> logout() async {
    // 백엔드 로그아웃 API 호출
    try {
      final dio = ref.read(dioProvider);
      await dio.post('/api/v1/logout');
    } catch (_) {
      // API 호출 실패해도 로컬 토큰은 삭제
    }

    // 로컬 토큰 삭제
    await clear();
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
