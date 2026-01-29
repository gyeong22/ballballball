import 'package:freezed_annotation/freezed_annotation.dart';
import '../../companion_list/tag_dto.dart';
import '../../companion_list/user_summary_dto.dart';

part 'companion_detail_dto.freezed.dart';
part 'companion_detail_dto.g.dart';

@freezed
class CompanionDetailDto with _$CompanionDetailDto {
  const factory CompanionDetailDto({
    required int companionId,
    required String title,
    required String content,
    required List<TagDto> tags,
    required int currentParticipants,
    required int maxParticipants,
    required bool isParticipate,
    required String status,        // "OPEN", "CLOSED", "FULL"
    required DateTime createdAt,   // 작성 일시
    required UserSummaryDto user,
  }) = _CompanionDetailDto;

  factory CompanionDetailDto.fromJson(Map<String, dynamic> json) =>
      _$CompanionDetailDtoFromJson(json);
}