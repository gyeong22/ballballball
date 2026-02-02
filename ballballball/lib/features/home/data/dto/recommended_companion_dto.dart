import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../companion/data/companion_list/tag_dto.dart';
import '../../../companion/data/companion_list/user_summary_dto.dart';

part 'recommended_companion_dto.freezed.dart';
part 'recommended_companion_dto.g.dart';

/// AI 추천 동행 아이템 DTO (매칭률 포함)
@freezed
class RecommendedCompanionItemDto with _$RecommendedCompanionItemDto {
  const factory RecommendedCompanionItemDto({
    required int companionId,
    required String title,
    required String content,
    required List<TagDto> tags,
    required int currentParticipants,
    required int maxParticipants,
    @JsonKey(name: 'participate', defaultValue: false)
    required bool isParticipate,
    required String status,
    DateTime? createdAt,
    required UserSummaryDto user,

    /// AI 매칭률 (0.0 ~ 1.0)
    @JsonKey(name: 'matching_rate') double? matchingRate,
  }) = _RecommendedCompanionItemDto;

  factory RecommendedCompanionItemDto.fromJson(Map<String, dynamic> json) =>
      _$RecommendedCompanionItemDtoFromJson(json);
}

/// AI 추천 동행 응답 DTO
@freezed
class RecommendedCompanionResponseDto with _$RecommendedCompanionResponseDto {
  const factory RecommendedCompanionResponseDto({
    @JsonKey(name: 'request_id') required String requestId,
    @JsonKey(name: 'session_id') required String sessionId,
    required String algo,
    required List<RecommendedCompanionItemDto> companions,
  }) = _RecommendedCompanionResponseDto;

  factory RecommendedCompanionResponseDto.fromJson(Map<String, dynamic> json) =>
      _$RecommendedCompanionResponseDtoFromJson(json);
}
