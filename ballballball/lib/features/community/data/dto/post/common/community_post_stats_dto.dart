import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_post_stats_dto.freezed.dart';
part 'community_post_stats_dto.g.dart';

@freezed
class CommunityPostStatsDto with _$CommunityPostStatsDto {
  const factory CommunityPostStatsDto({
    @Default(0) int viewCount,
    @Default(0) int likeCount,
    @Default(0) int commentCount,
  }) = _CommunityPostStatsDto;

  factory CommunityPostStatsDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityPostStatsDtoFromJson(json);
}
