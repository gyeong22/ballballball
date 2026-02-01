import 'package:freezed_annotation/freezed_annotation.dart';
import 'companion_list_dto.dart';

part 'companion_response_dto.freezed.dart';
part 'companion_response_dto.g.dart';

/// 동행 목록 조회 응답 DTO (페이지네이션 포함)
@freezed
class CompanionResponseDto with _$CompanionResponseDto {
  const factory CompanionResponseDto({
    required List<CompanionDto> companions,
    @Default(0) int page,
    @Default(1) int totalPages,
  }) = _CompanionResponseDto;

  factory CompanionResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CompanionResponseDtoFromJson(json);
}

/// API 전체 응답 래퍼 DTO
@Freezed(genericArgumentFactories: true)
class ApiResponseDto<T> with _$ApiResponseDto<T> {
  const factory ApiResponseDto({
    required bool success,
    required String code,
    String? message,
    required T data,
  }) = _ApiResponseDto<T>;

  factory ApiResponseDto.fromJson(
      Map<String, dynamic> json,
      T Function(Object?) fromJsonT,
      ) =>
      _$ApiResponseDtoFromJson(json, fromJsonT);
}