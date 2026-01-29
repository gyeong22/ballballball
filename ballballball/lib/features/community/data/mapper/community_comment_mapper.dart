import '../../domain/entity/community_comment_create_entity.dart';
import '../../domain/entity/community_comment_entity.dart';
import '../../domain/entity/community_comment_list_entity.dart';
import '../../domain/entity/community_comment_update_entity.dart';
import '../dto/comment/community_comment_create_request_dto.dart';
import '../dto/comment/community_comment_dto.dart';
import '../dto/comment/community_comment_list_dto.dart';
import '../dto/comment/community_comment_update_request_dto.dart';
import 'community_user_mapper.dart';

class CommunityCommentMapper {
  const CommunityCommentMapper._();

  static CommunityCommentEntity toEntity(CommunityCommentDto dto) {
    return CommunityCommentEntity(
      id: dto.id,
      postId: dto.postId,
      author: CommunityUserMapper.toEntity(dto.author),
      content: dto.content,
      likeCount: dto.likeCount,
      isLiked: dto.isLiked,
      parentCommentId: dto.parentCommentId,
      createdAt: _parseDate(dto.createdAt),
      updatedAt: _parseDate(dto.updatedAt),
    );
  }

  static CommunityCommentListEntity toListEntity(CommunityCommentListDto dto) {
    return CommunityCommentListEntity(
      comments: dto.items.map(toEntity).toList(),
      nextCursor: dto.nextCursor,
      hasMore: dto.hasMore,
    );
  }

  static CommunityCommentCreateRequestDto toCreateDto(
      CommunityCommentCreateEntity entity,
      ) {
    return CommunityCommentCreateRequestDto(
      content: entity.content,
      parentCommentId: entity.parentCommentId,
    );
  }

  static CommunityCommentUpdateRequestDto toUpdateDto(
      CommunityCommentUpdateEntity entity,
      ) {
    return CommunityCommentUpdateRequestDto(
      content: entity.content,
    );
  }

  static DateTime _parseDate(String value) {
    return DateTime.tryParse(value) ?? DateTime.fromMillisecondsSinceEpoch(0);
  }
}
