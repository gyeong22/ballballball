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
    // 서버 로그에 맞춰 필드 구조를 평평하게 변경
    required int userId,
    required String nickname,
    String? profileImageUrl, // null이 들어오므로 반드시 String?

    // 만약 서버 응답에 없는데 UI에서 써야 한다면
    // 기본값을 주거나 서버에서 보내주도록 수정해야 합니다.
    @Default(0) int applicationId,
    DateTime? createdAt,
  }) = _ApplicationListItemDto;

  factory ApplicationListItemDto.fromJson(Map<String, dynamic> json) =>
      _$ApplicationListItemDtoFromJson(json);
}