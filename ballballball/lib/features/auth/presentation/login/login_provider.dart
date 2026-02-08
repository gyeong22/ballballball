import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/auth/auth_provider.dart';
import '../../../../core/providers/dio_provider.dart';
import '../../../../core/services/fcm_service.dart';
import '../../data/login/data_source/login_data_source.dart';
import '../../data/login/data_source/login_data_source_impl.dart';
import '../../data/login/login_repository_impl.dart';
import '../../domain/login/login_entity.dart';
import '../../domain/login/login_repository.dart';
import '../../domain/login/usecases/fetch_kakao_url_usecase.dart';
import '../../domain/login/usecases/fetch_naver_url_usecase.dart';
import '../../domain/login/usecases/login_with_kakao_usecase.dart';
import '../../domain/login/usecases/login_with_naver_usecase.dart';
import '../../domain/login/usecases/test_login_usecase.dart';
import 'login_state.dart';

part 'login_provider.g.dart';

// DataSource Provider
@riverpod
LoginDataSource loginDataSource(LoginDataSourceRef ref) {
  return LoginDataSourceImpl(ref.watch(dioProvider));
}

// Repository Provider
@riverpod
LoginRepository loginRepository(LoginRepositoryRef ref) {
  return LoginRepositoryImpl(ref.watch(loginDataSourceProvider));
}

// UseCase Providers
@riverpod
FetchNaverUrlUseCase fetchNaverUrlUseCase(FetchNaverUrlUseCaseRef ref) {
  return FetchNaverUrlUseCase(ref.watch(loginRepositoryProvider));
}

@riverpod
LoginWithNaverUseCase loginWithNaverUseCase(LoginWithNaverUseCaseRef ref) {
  return LoginWithNaverUseCase(ref.watch(loginRepositoryProvider));
}

@riverpod
FetchKakaoUrlUseCase fetchKakaoUrlUseCase(FetchKakaoUrlUseCaseRef ref) {
  return FetchKakaoUrlUseCase(ref.watch(loginRepositoryProvider));
}

@riverpod
LoginWithKakaoUseCase loginWithKakaoUseCase(LoginWithKakaoUseCaseRef ref) {
  return LoginWithKakaoUseCase(ref.watch(loginRepositoryProvider));
}

@riverpod
TestLoginUseCase testLoginUseCase(TestLoginUseCaseRef ref) {
  return TestLoginUseCase(ref.watch(loginRepositoryProvider));
}

// Notifier Provider
@riverpod
class LoginNotifier extends _$LoginNotifier {
  @override
  LoginState build() {
    return const LoginState.initial();
  }

  // 네이버 로그인 URL 가져오기
  Future<String?> fetchNaverAuthorizeUrl() async {
    state = const LoginState.loading();
    try {
      final url = await ref.read(fetchNaverUrlUseCaseProvider)();
      state = const LoginState.initial();
      return url;
    } catch (e) {
      state = LoginState.error(message: e.toString());
      return null;
    }
  }

  // 네이버 로그인 처리
  Future<LoginEntity?> loginWithNaver({
    required String code,
    required String state,
  }) async {
    return _processLogin(
      () => ref.read(loginWithNaverUseCaseProvider)(code: code, state: state),
    );
  }

  // 카카오 로그인 URL 가져오기
  Future<String?> fetchKakaoAuthorizeUrl() async {
    state = const LoginState.loading();
    try {
      final url = await ref.read(fetchKakaoUrlUseCaseProvider)();
      state = const LoginState.initial();
      return url;
    } catch (e) {
      state = LoginState.error(message: e.toString());
      return null;
    }
  }

  // 카카오 로그인 처리
  Future<LoginEntity?> loginWithKakao({
    required String code,
    required String state,
  }) async {
    return _processLogin(
      () => ref.read(loginWithKakaoUseCaseProvider)(code: code, state: state),
    );
  }

  // 테스트 로그인 처리
  Future<LoginEntity?> testLogin({required String key}) async {
    return _processLogin(
      () => ref.read(testLoginUseCaseProvider)(key: key),
    );
  }

  // 공통 로그인 처리 로직
  Future<LoginEntity?> _processLogin(
    Future<LoginEntity> Function() action,
  ) async {
    state = const LoginState.loading();
    try {
      final result = await action();
      final accessToken = result.accessToken;
      final refreshToken = result.refreshToken;

      if (accessToken != null && accessToken.isNotEmpty) {
        // 1. 토큰 저장
        await ref.read(authNotifierProvider.notifier).setTokens(
              accessToken: accessToken,
              refreshToken: refreshToken,
            );

        // 2. FCM 토큰 등록
        await _registerFcmToken();
      }

      state = LoginState.success(result: result);
      return result;
    } catch (e) {
      state = LoginState.error(message: e.toString());
      return null;
    }
  }

  // FCM 토큰 등록
  Future<void> _registerFcmToken() async {
    try {
      final fcmToken = await FirebaseMessaging.instance.getToken();
      debugPrint('🔥 FCM 토큰: $fcmToken');
      if (fcmToken != null) {
        await ref.read(fcmServiceProvider).registerFcmToken(fcmToken);
      }
    } catch (e) {
      // FCM 등록 실패해도 로그인은 성공 처리
      print('FCM 토큰 등록 실패: $e');
    }
  }
}
