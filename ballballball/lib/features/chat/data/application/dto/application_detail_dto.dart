import 'package:freezed_annotation/freezed_annotation.dart';

part 'application_detail_dto.freezed.dart';
part 'application_detail_dto.g.dart';

/// 가입요청 상세 응답 DTO
@freezed
class ApplicationDetailResponseDto with _$ApplicationDetailResponseDto {
  const factory ApplicationDetailResponseDto({
    required bool success,
    String? code,
    String? message,
    required ApplicationDetailDto data,
  }) = _ApplicationDetailResponseDto;

  factory ApplicationDetailResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ApplicationDetailResponseDtoFromJson(json);
}

/// 가입요청 상세 DTO
@freezed
class ApplicationDetailDto with _$ApplicationDetailDto {
  const factory ApplicationDetailDto({
    required int applicationId,
    required DateTime createdAt,
    required String message,
    required CompanionSimpleDto companion,
    required ApplicantUserDetailDto applicantUser,
  }) = _ApplicationDetailDto;

  factory ApplicationDetailDto.fromJson(Map<String, dynamic> json) =>
      _$ApplicationDetailDtoFromJson(json);
}

/// 동행 간단 정보 DTO
@freezed
class CompanionSimpleDto with _$CompanionSimpleDto {
  const factory CompanionSimpleDto({
    required int companionId,
    required String title,
  }) = _CompanionSimpleDto;

  factory CompanionSimpleDto.fromJson(Map<String, dynamic> json) =>
      _$CompanionSimpleDtoFromJson(json);
}

/// 신청자 상세 정보 DTO
@freezed
class ApplicantUserDetailDto with _$ApplicantUserDetailDto {
  const factory ApplicantUserDetailDto({
    required int userId,
    @JsonKey(name: 'username') required String nickname,
    @JsonKey(name: 'ageGroup') required String age,
    String? gender,
    @JsonKey(name: 'profileImg') String? profileImage,
  }) = _ApplicantUserDetailDto;

  factory ApplicantUserDetailDto.fromJson(Map<String, dynamic> json) =>
      _$ApplicantUserDetailDtoFromJson(json);
}
