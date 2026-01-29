// lib/core/providers/dio_provider.dart
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../error/dio_error_interceptor.dart';
import '../auth/auth_provider.dart';

part 'dio_provider.g.dart';

@riverpod
Dio dio(DioRef ref) {
  final host = kIsWeb
      ? 'localhost'
      : (defaultTargetPlatform == TargetPlatform.android
          ? '10.0.2.2'
          : 'localhost');
  final dio = Dio(
    BaseOptions(
      baseUrl: 'http://$host:8080',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  // 에러 인터셉터 추가
  dio.interceptors.add(DioErrorInterceptor());

  // 인증 토큰 자동 추가
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        final tokens = await ref.read(authStorageProvider).readTokens();
        final accessToken = tokens.accessToken;
        if (accessToken != null &&
            accessToken.isNotEmpty &&
            !options.headers.containsKey('Authorization')) {
          options.headers['Authorization'] = 'Bearer $accessToken';
        }
        handler.next(options);
      },
    ),
  );

  // 로깅 인터셉터 (개발 환경에서만)
  dio.interceptors.add(
    LogInterceptor(
      requestBody: true,
      responseBody: true,
      error: true,
      requestHeader: true,
      responseHeader: false,
    ),
  );

  return dio;
}
