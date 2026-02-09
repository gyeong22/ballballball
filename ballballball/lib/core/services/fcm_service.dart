import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../providers/dio_provider.dart';

part 'fcm_service.g.dart';

@riverpod
FcmService fcmService(FcmServiceRef ref) {
  final dio = ref.watch(dioProvider);
  return FcmService(dio);
}

class FcmService {
  final Dio _dio;

  FcmService(this._dio);

  /// FCM 토큰을 서버에 등록합니다.
  Future<bool> registerFcmToken(String fcmToken) async {
    try {
      final response = await _dio.post(
        '/api/v1/notifications/fcm-token',
        data: {
          'token': fcmToken,
        },
      );

      return response.statusCode == 200 || response.statusCode == 201;
    } on DioException {
      return false;
    }
  }

  /// FCM 토큰을 서버에서 삭제합니다 (로그아웃 시 사용).
  Future<bool> unregisterFcmToken(String fcmToken) async {
    try {
      final response = await _dio.delete(
        '/api/v1/notifications/fcm-token',
        data: {
          'token': fcmToken,
        },
      );

      return response.statusCode == 200 || response.statusCode == 204;
    } on DioException {
      return false;
    }
  }
}
