import 'dart:io';
import 'package:dio/dio.dart';
import 'error_codes.dart';
import 'error_response.dart';
import 'exceptions.dart';

/// Dio 에러를 가로채서 AppException으로 변환하는 Interceptor
class DioErrorInterceptor extends Interceptor {
  static const int maxRetries = 3;
  static const Duration retryDelay = Duration(seconds: 1);

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // 재시도 가능한 에러인지 확인
    if (_shouldRetry(err)) {
      final retryCount = err.requestOptions.extra['retryCount'] as int? ?? 0;

      if (retryCount < maxRetries) {
        print('🔄 재시도 중... (${retryCount + 1}/$maxRetries)');

        // 재시도 딜레이
        await Future.delayed(retryDelay);

        // 재시도 카운트 증가
        err.requestOptions.extra['retryCount'] = retryCount + 1;

        try {
          // 재시도 - 기존 Dio 인스턴스의 설정(인터셉터 등)을 유지하기 위해
          // requestOptions에 저장된 설정을 그대로 사용
          final retryDio = Dio(BaseOptions(
            baseUrl: err.requestOptions.baseUrl,
            headers: err.requestOptions.headers,
          ));
          final response = await retryDio.fetch(err.requestOptions);
          return handler.resolve(response);
        } catch (e) {
          // 재시도 실패 시 다시 onError 호출
          if (e is DioException) {
            return onError(e, handler);
          }
        }
      }
    }

    // AppException으로 변환
    final appException = _mapDioErrorToAppException(err);

    // 로깅
    _logError(err, appException);

    // 변환된 Exception을 error에 담아서 전달
    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        response: err.response,
        type: err.type,
        error: appException,
      ),
    );
  }

  /// 재시도 가능한 에러인지 확인
  bool _shouldRetry(DioException err) {
    // 네트워크 일시적 오류만 재시도
    return err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        (err.type == DioExceptionType.connectionError &&
            err.error is SocketException);
  }

  /// DioException → AppException 변환
  AppException _mapDioErrorToAppException(DioException err) {
    switch (err.type) {
    // 연결 타임아웃
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return TimeoutException(
          '서버 응답 시간이 초과되었습니다',
          code: ErrorCodes.timeout,
          stackTrace: err.stackTrace,
        );

    // 네트워크 연결 실패
      case DioExceptionType.connectionError:
        return NetworkException(
          '네트워크 연결에 실패했습니다',
          code: ErrorCodes.networkError,
          stackTrace: err.stackTrace,
        );

    // HTTP 응답 에러
      case DioExceptionType.badResponse:
        return _handleBadResponse(err);

    // 요청 취소
      case DioExceptionType.cancel:
        return NetworkException(
          '요청이 취소되었습니다',
          stackTrace: err.stackTrace,
        );

    // 기타
      case DioExceptionType.unknown:
      case DioExceptionType.badCertificate:
      default:
        return NetworkException(
          '알 수 없는 네트워크 오류가 발생했습니다',
          code: ErrorCodes.networkError,
          stackTrace: err.stackTrace,
        );
    }
  }

  /// HTTP 응답 에러 처리
  AppException _handleBadResponse(DioException err) {
    final statusCode = err.response?.statusCode;
    final responseData = err.response?.data;

    // API 에러 응답 파싱 시도
    ApiErrorResponse? errorResponse;
    try {
      if (responseData is Map<String, dynamic>) {
        errorResponse = ApiErrorResponse.fromJson(responseData);
      }
    } catch (e) {
      print('⚠️ 에러 응답 파싱 실패: $e');
    }

    final message = errorResponse?.message ?? _getDefaultErrorMessage(statusCode);
    final code = errorResponse?.code;
    final data = errorResponse?.data;

    // HTTP 상태 코드별 Exception 생성
    switch (statusCode) {
      case 400:
        return ValidationException(
          message,
          code: code,
          data: data,
          stackTrace: err.stackTrace,
        );

      case 401:
        return UnauthorizedException(
          message,
          code: code,
          data: data,
          stackTrace: err.stackTrace,
        );

      case 403:
        return ForbiddenException(
          message,
          code: code,
          data: data,
          stackTrace: err.stackTrace,
        );

      case 404:
        return NotFoundException(
          message,
          code: code,
          data: data,
          stackTrace: err.stackTrace,
        );

      case 409:
        return BusinessException(
          message,
          code: code,
          data: data,
          stackTrace: err.stackTrace,
        );

      case 500:
      case 502:
      case 503:
        return ServerException(
          message,
          code: code,
          data: data,
          stackTrace: err.stackTrace,
        );

      default:
        return ServerException(
          message,
          code: code,
          data: data,
          stackTrace: err.stackTrace,
        );
    }
  }

  /// 상태 코드별 기본 에러 메시지
  String _getDefaultErrorMessage(int? statusCode) {
    switch (statusCode) {
      case 400:
        return '잘못된 요청입니다';
      case 401:
        return '로그인이 필요합니다';
      case 403:
        return '권한이 없습니다';
      case 404:
        return '요청한 리소스를 찾을 수 없습니다';
      case 409:
        return '요청을 처리할 수 없습니다';
      case 500:
        return '서버 오류가 발생했습니다';
      case 502:
        return '서버에 연결할 수 없습니다';
      case 503:
        return '서비스를 일시적으로 사용할 수 없습니다';
      default:
        return '알 수 없는 오류가 발생했습니다';
    }
  }

  /// 에러 로깅
  void _logError(DioException err, AppException appException) {
    print('❌ ========== API ERROR ==========');
    print('📍 URL: ${err.requestOptions.uri}');
    print('📍 Method: ${err.requestOptions.method}');
    print('📍 Status Code: ${err.response?.statusCode}');
    print('📍 Error Type: ${err.type}');
    print('📍 Message: ${appException.message}');
    print('📍 Code: ${appException.code}');
    if (appException.data != null) {
      print('📍 Data: ${appException.data}');
    }
    print('================================');
  }
}