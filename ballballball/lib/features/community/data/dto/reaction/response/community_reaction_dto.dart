import 'package:freezed_annotation/freezed_annotation.dart';

import '../../post/common/community_post_stats_dto.dart';

part 'community_reaction_dto.freezed.dart';
part 'community_reaction_dto.g.dart';

/// 리액션 토글 응답 DTO
@freezed
class CommunityReactionDto with _$CommunityReactionDto {
  const factory CommunityReactionDto({
    @Default(0) int postId,
    String? myReaction,
    @Default(CommunityPostStatsDto()) CommunityPostStatsDto stats,
  }) = _CommunityReactionDto;

  factory CommunityReactionDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityReactionDtoFromJson(json);
}
