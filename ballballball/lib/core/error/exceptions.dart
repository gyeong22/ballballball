/// 앱 전체에서 사용하는 기본 Exception
abstract class AppException implements Exception {
  final String message;
  final String? code;
  final Map<String, dynamic>? data;
  final StackTrace? stackTrace;

  AppException(
      this.message, {
        this.code,
        this.data,
        this.stackTrace,
      });

  @override
  String toString() => 'AppException: $message (code: $code)';
}

/// 인증 실패 (401)
class UnauthorizedException extends AppException {
  UnauthorizedException(
      super.message, {
        super.code,
        super.data,
        super.stackTrace,
      });
}

/// 권한 없음 (403)
class ForbiddenException extends AppException {
  ForbiddenException(
      super.message, {
        super.code,
        super.data,
        super.stackTrace,
      });
}

/// 리소스 없음 (404)
class NotFoundException extends AppException {
  NotFoundException(
      super.message, {
        super.code,
        super.data,
        super.stackTrace,
      });
}

/// 검증 실패 (400)
class ValidationException extends AppException {
  ValidationException(
      super.message, {
        super.code,
        super.data,
        super.stackTrace,
      });
}

/// 서버 에러 (500)
class ServerException extends AppException {
  ServerException(
      super.message, {
        super.code,
        super.data,
        super.stackTrace,
      });
}

/// 네트워크 에러
class NetworkException extends AppException {
  NetworkException(
      super.message, {
        super.code,
        super.data,
        super.stackTrace,
      });
}

/// 타임아웃 에러
class TimeoutException extends AppException {
  TimeoutException(
      super.message, {
        super.code,
        super.data,
        super.stackTrace,
      });
}

/// JSON 파싱 에러
class ParseException extends AppException {
  ParseException(
      super.message, {
        super.code,
        super.data,
        super.stackTrace,
      });
}

/// 비즈니스 로직 에러
class BusinessException extends AppException {
  BusinessException(
      super.message, {
        super.code,
        super.data,
        super.stackTrace,
      });
}