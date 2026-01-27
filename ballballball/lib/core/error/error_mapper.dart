import 'exceptions.dart';
import 'failures.dart';

/// Exception → Failure 변환
class ErrorMapper {
  ErrorMapper._();

  /// Exception을 Failure로 변환
  static Failure mapExceptionToFailure(Exception exception) {
    if (exception is UnauthorizedException) {
      return Failure.unauthorized(
        message: exception.message,
        code: exception.code,
      );
    }

    if (exception is ForbiddenException) {
      return Failure.forbidden(
        message: exception.message,
        code: exception.code,
      );
    }

    if (exception is NotFoundException) {
      return Failure.notFound(
        message: exception.message,
        code: exception.code,
      );
    }

    if (exception is ValidationException) {
      return Failure.validation(
        message: exception.message,
        code: exception.code,
        data: exception.data,
      );
    }

    if (exception is ServerException) {
      return Failure.server(
        message: exception.message,
        code: exception.code,
      );
    }

    if (exception is NetworkException) {
      return Failure.network(
        message: exception.message,
        code: exception.code,
      );
    }

    if (exception is TimeoutException) {
      return Failure.timeout(
        message: exception.message,
        code: exception.code,
      );
    }

    if (exception is BusinessException) {
      return Failure.business(
        message: exception.message,
        code: exception.code,
      );
    }

    // 알 수 없는 에러
    return Failure.unknown(
      message: exception.toString(),
    );
  }

  /// Failure에서 사용자에게 보여줄 메시지 추출
  static String getDisplayMessage(Failure failure) {
    return failure.when(
      network: (message, _) => message,
      unauthorized: (message, _) => message,
      forbidden: (message, _) => message,
      notFound: (message, _) => message,
      validation: (message, _, __) => message,
      server: (message, _) => message,
      timeout: (message, _) => message,
      business: (message, _) => message,
      unknown: (message, _) => message,
    );
  }
}