import '../../domain/entity/community_reaction_entity.dart';
import '../dto/reaction/request/community_reaction_request_dto.dart';
import '../dto/reaction/response/community_reaction_dto.dart';

class CommunityReactionMapper {
  const CommunityReactionMapper._();

  static CommunityReactionEntity toEntity(CommunityReactionDto dto) {
    return CommunityReactionEntity(
      postId: dto.postId,
      myReaction: dto.myReaction,
      viewCount: dto.stats.viewCount,
      likeCount: dto.stats.likeCount,
      commentCount: dto.stats.commentCount,
    );
  }

  static CommunityReactionRequestDto toRequestDto(String type) {
    return CommunityReactionRequestDto(type: type);
  }
}
