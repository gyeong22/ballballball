import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

/// UI에서 사용할 Failure (Union Type)
@freezed
class Failure with _$Failure {
  /// 네트워크 에러
  const factory Failure.network({
    required String message,
    String? code,
  }) = NetworkFailure;

  /// 인증 실패
  const factory Failure.unauthorized({
    required String message,
    String? code,
  }) = UnauthorizedFailure;

  /// 권한 없음
  const factory Failure.forbidden({
    required String message,
    String? code,
  }) = ForbiddenFailure;

  /// 리소스 없음
  const factory Failure.notFound({
    required String message,
    String? code,
  }) = NotFoundFailure;

  /// 검증 실패
  const factory Failure.validation({
    required String message,
    String? code,
    Map<String, dynamic>? data,
  }) = ValidationFailure;

  /// 서버 에러
  const factory Failure.server({
    required String message,
    String? code,
  }) = ServerFailure;

  /// 타임아웃
  const factory Failure.timeout({
    required String message,
    String? code,
  }) = TimeoutFailure;

  /// 비즈니스 로직 에러
  const factory Failure.business({
    required String message,
    String? code,
  }) = BusinessFailure;

  /// 알 수 없는 에러
  const factory Failure.unknown({
    required String message,
    String? code,
  }) = UnknownFailure;
}