import '../../domain/entity/community_reaction_entity.dart';
import '../dto/reaction/community_reaction_dto.dart';
import '../dto/reaction/community_reaction_request_dto.dart';

class CommunityReactionMapper {
  const CommunityReactionMapper._();

  static CommunityReactionEntity toEntity(CommunityReactionDto dto) {
    return CommunityReactionEntity(
      reacted: dto.reacted,
      reactionType: dto.reactionType,
      likeCount: dto.likeCount,
      dislikeCount: dto.dislikeCount,
    );
  }

  static CommunityReactionRequestDto toRequestDto(String type) {
    return CommunityReactionRequestDto(type: type);
  }
}
