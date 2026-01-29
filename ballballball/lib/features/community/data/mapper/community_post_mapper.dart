import '../../domain/entity/community_post_create_entity.dart';
import '../../domain/entity/community_post_entity.dart';
import '../../domain/entity/community_post_list_entity.dart';
import '../../domain/entity/community_post_update_entity.dart';
import '../dto/post/community_post_create_request_dto.dart';
import '../dto/post/community_post_dto.dart';
import '../dto/post/community_post_list_dto.dart';
import '../dto/post/community_post_update_request_dto.dart';
import 'community_user_mapper.dart';

class CommunityPostMapper {
  const CommunityPostMapper._();

  static CommunityPostEntity toEntity(CommunityPostDto dto) {
    return CommunityPostEntity(
      id: dto.id,
      title: dto.title,
      content: dto.content,
      category: dto.category,
      images: dto.images,
      author: CommunityUserMapper.toEntity(dto.author),
      viewCount: dto.viewCount,
      commentCount: dto.commentCount,
      likeCount: dto.likeCount,
      dislikeCount: dto.dislikeCount,
      myReaction: dto.myReaction,
      createdAt: _parseDate(dto.createdAt),
      updatedAt: _parseDate(dto.updatedAt),
    );
  }

  static CommunityPostListEntity toListEntity(CommunityPostListDto dto) {
    return CommunityPostListEntity(
      posts: dto.items.map(toEntity).toList(),
      nextCursor: dto.nextCursor,
      hasMore: dto.hasMore,
    );
  }

  static CommunityPostCreateRequestDto toCreateDto(
      CommunityPostCreateEntity entity,
      ) {
    return CommunityPostCreateRequestDto(
      title: entity.title,
      content: entity.content,
      category: entity.category,
      images: entity.images,
    );
  }

  static CommunityPostUpdateRequestDto toUpdateDto(
      CommunityPostUpdateEntity entity,
      ) {
    return CommunityPostUpdateRequestDto(
      title: entity.title,
      content: entity.content,
      category: entity.category,
      images: entity.images,
    );
  }

  static DateTime _parseDate(String value) {
    return DateTime.tryParse(value) ?? DateTime.fromMillisecondsSinceEpoch(0);
  }
}
