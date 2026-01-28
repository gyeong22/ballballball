import 'package:freezed_annotation/freezed_annotation.dart';

part 'application_list_dto.freezed.dart';
part 'application_list_dto.g.dart';

/// 가입요청 목록 응답 DTO
@freezed
class ApplicationListResponseDto with _$ApplicationListResponseDto {
  const factory ApplicationListResponseDto({
    required bool success,
    String? code,
    String? message,
    required ApplicationListDataDto data,
  }) = _ApplicationListResponseDto;

  factory ApplicationListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ApplicationListResponseDtoFromJson(json);
}

/// 가입요청 목록 데이터 DTO
@freezed
class ApplicationListDataDto with _$ApplicationListDataDto {
  const factory ApplicationListDataDto({
    required List<ApplicationListItemDto> applications,
  }) = _ApplicationListDataDto;

  factory ApplicationListDataDto.fromJson(Map<String, dynamic> json) =>
      _$ApplicationListDataDtoFromJson(json);
}

/// 가입요청 목록 아이템 DTO
@freezed
class ApplicationListItemDto with _$ApplicationListItemDto {
  const factory ApplicationListItemDto({
    required int applicationId,
    required ApplicantUserSimpleDto applicantUser,
    required DateTime createdAt,
  }) = _ApplicationListItemDto;

  factory ApplicationListItemDto.fromJson(Map<String, dynamic> json) =>
      _$ApplicationListItemDtoFromJson(json);
}

/// 신청자 간단 정보 DTO
@freezed
class ApplicantUserSimpleDto with _$ApplicantUserSimpleDto {
  const factory ApplicantUserSimpleDto({
    required int userId,
    required String nickname,
  }) = _ApplicantUserSimpleDto;

  factory ApplicantUserSimpleDto.fromJson(Map<String, dynamic> json) =>
      _$ApplicantUserSimpleDtoFromJson(json);
}
