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
        '/api/fcm/token',  // 실제 API 엔드포인트에 맞게 수정
        data: {
          'token': fcmToken,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        print('FCM 토큰 등록 성공');
        return true;
      }
      return false;
    } on DioException catch (e) {
      print('FCM 토큰 등록 실패: ${e.message}');
      return false;
    }
  }

  /// FCM 토큰을 서버에서 삭제합니다 (로그아웃 시 사용).
  Future<bool> unregisterFcmToken(String fcmToken) async {
    try {
      final response = await _dio.delete(
        '/api/fcm/token',  // 실제 API 엔드포인트에 맞게 수정
        data: {
          'token': fcmToken,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        print('FCM 토큰 삭제 성공');
        return true;
      }
      return false;
    } on DioException catch (e) {
      print('FCM 토큰 삭제 실패: ${e.message}');
      return false;
    }
  }
}
