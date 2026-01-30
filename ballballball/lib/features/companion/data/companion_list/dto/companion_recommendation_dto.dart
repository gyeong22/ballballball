import 'package:freezed_annotation/freezed_annotation.dart';
import '../companion_list_dto.dart';

part 'companion_recommendation_dto.freezed.dart';
part 'companion_recommendation_dto.g.dart';

/// 추천 동행 응답 DTO
@freezed
class CompanionRecommendationDto with _$CompanionRecommendationDto {
  const factory CompanionRecommendationDto({
    @JsonKey(name: 'request_id') required String requestId,
    @JsonKey(name: 'session_id') required String sessionId,
    required String algo,
    required List<CompanionDto> companions,
  }) = _CompanionRecommendationDto;

  factory CompanionRecommendationDto.fromJson(Map<String, dynamic> json) =>
      _$CompanionRecommendationDtoFromJson(json);
}
