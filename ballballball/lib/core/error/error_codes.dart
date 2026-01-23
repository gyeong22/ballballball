/// 서버에서 정의한 에러 코드 상수
class ErrorCodes {
  ErrorCodes._();

  // 인증 관련
  static const String unauthorized = 'UNAUTHORIZED';
  static const String forbidden = 'FORBIDDEN';
  static const String tokenExpired = 'TOKEN_EXPIRED';
  static const String invalidToken = 'INVALID_TOKEN';

  // 리소스 관련
  static const String notFound = 'NOT_FOUND';
  static const String alreadyExists = 'ALREADY_EXISTS';

  // 검증 관련
  static const String validationError = 'VALIDATION_ERROR';
  static const String invalidInput = 'INVALID_INPUT';

  // 비즈니스 로직 관련
  static const String companionFull = 'COMPANION_FULL';
  static const String companionExpired = 'COMPANION_EXPIRED';
  static const String alreadyJoined = 'ALREADY_JOINED';

  // 서버 관련
  static const String serverError = 'SERVER_ERROR';
  static const String serviceUnavailable = 'SERVICE_UNAVAILABLE';

  // 네트워크 관련
  static const String networkError = 'NETWORK_ERROR';
  static const String timeout = 'TIMEOUT';
}