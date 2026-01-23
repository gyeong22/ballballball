import 'package:freezed_annotation/freezed_annotation.dart';

part 'error_response.freezed.dart';
part 'error_response.g.dart';

/// API 에러 응답 DTO
@freezed
class ApiErrorResponse with _$ApiErrorResponse {
  const ApiErrorResponse._();
  const factory ApiErrorResponse({
    required bool success,
    required String code,
    required String message,
    Map<String, dynamic>? data,  // @Default(null) 제거
  }) = _ApiErrorResponse;

  factory ApiErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorResponseFromJson(json);
}

/// Validation 에러의 추가 정보
@freezed
class ValidationErrorData with _$ValidationErrorData {
  const ValidationErrorData._();
  const factory ValidationErrorData({
    required String field,
    required String error,
  }) = _ValidationErrorData;

  factory ValidationErrorData.fromJson(Map<String, dynamic> json) =>
      _$ValidationErrorDataFromJson(json);
}