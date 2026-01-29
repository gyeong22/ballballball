import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_reaction_dto.freezed.dart';
part 'community_reaction_dto.g.dart';

@freezed
class CommunityReactionDto with _$CommunityReactionDto {
  const factory CommunityReactionDto({
    @Default(false) bool reacted,
    String? reactionType,
    @Default(0) int likeCount,
    @Default(0) int dislikeCount,
  }) = _CommunityReactionDto;

  factory CommunityReactionDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityReactionDtoFromJson(json);
}
