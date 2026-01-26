import 'package:freezed_annotation/freezed_annotation.dart';
import 'tag_dto.dart';

part 'companion_list_dto.freezed.dart';
part 'companion_list_dto.g.dart';

/// 동행 DTO (API 응답 구조)
@freezed
class CompanionDto with _$CompanionDto {
  const factory CompanionDto({
    required int companionId,
    required String title,
    required String content,
    required List<TagDto> tags,
    required int currentParticipants,
    required int maxParticipants,
    required String profileImg,
    required String userId,
    required String username,
    required String ageGroup,
    required String gender,
    required String status,        // "OPEN", "CLOSED", "FULL"
  }) = _CompanionDto;

  factory CompanionDto.fromJson(Map<String, dynamic> json) =>
      _$CompanionDtoFromJson(json);
}