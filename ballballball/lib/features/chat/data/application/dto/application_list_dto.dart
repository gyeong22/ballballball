import 'package:freezed_annotation/freezed_annotation.dart';

part 'application_list_dto.freezed.dart';
part 'application_list_dto.g.dart';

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

@freezed
class ApplicationListDataDto with _$ApplicationListDataDto {
  const factory ApplicationListDataDto({
    required List<ApplicationListItemDto> applications,
  }) = _ApplicationListDataDto;

  factory ApplicationListDataDto.fromJson(Map<String, dynamic> json) =>
      _$ApplicationListDataDtoFromJson(json);
}

@freezed
class ApplicationListItemDto with _$ApplicationListItemDto {
  const factory ApplicationListItemDto({
    required int applicationId,
    required int userId,
    String? nickname,
    String? profileImageKey,
    DateTime? createdAt,
  }) = _ApplicationListItemDto;

  factory ApplicationListItemDto.fromJson(Map<String, dynamic> json) =>
      _$ApplicationListItemDtoFromJson(json);
}