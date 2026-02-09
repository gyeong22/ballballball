import '../../domain/entity/community_post_create_entity.dart';
import '../../domain/entity/community_post_entity.dart';
import '../../domain/entity/community_post_list_entity.dart';
import '../../domain/entity/community_post_update_entity.dart';
import '../../domain/entity/community_user_entity.dart';
import '../dto/post/request/community_post_create_request_dto.dart';
import '../dto/post/request/community_post_update_request_dto.dart';
import '../dto/post/response/community_post_dto.dart';
import '../dto/post/response/community_post_list_dto.dart';
import '../dto/post/response/community_post_list_item_dto.dart';
import '../dto/post/response/community_post_media_dto.dart';
import '../dto/user/community_user_dto.dart';

class CommunityPostMapper {
  const CommunityPostMapper._();

  /// 게시글 상세 DTO → Entity 변환
  static CommunityPostEntity toEntity(CommunityPostDto dto) {
    return CommunityPostEntity(
      id: dto.postId,
      title: dto.title,
      content: dto.content,
      category: dto.category.name,
      categoryId: dto.category.id,
      images: _mediaUrls(dto.media),
      author: _toUserEntity(dto.author),
      viewCount: dto.stats.viewCount,
      commentCount: dto.stats.commentCount,
      likeCount: dto.stats.likeCount,
      myReaction: dto.myReaction,
      status: dto.status,
      createdAt: _parseDate(dto.createdAt),
      updatedAt: _parseDate(dto.updatedAt),
    );
  }

  /// 게시글 목록 아이템 DTO → Entity 변환
  static CommunityPostEntity toEntityFromListItem(CommunityPostListItemDto dto) {
    final thumbnailUrl = dto.thumbnailUrl;
    return CommunityPostEntity(
      id: dto.postId,
      title: dto.title,
      content: dto.preview,
      category: dto.category.name,
      categoryId: dto.category.id,
      images:
          thumbnailUrl != null && thumbnailUrl.isNotEmpty ? [thumbnailUrl] : const [],
      author: _toUserEntity(dto.author),
      viewCount: dto.stats.viewCount,
      commentCount: dto.stats.commentCount,
      likeCount: dto.stats.likeCount,
      myReaction: dto.myReaction,
      status: 'ACTIVE',
      createdAt: _parseDate(dto.createdAt),
      updatedAt: _parseDate(
          dto.updatedAt.isNotEmpty ? dto.updatedAt : dto.createdAt),
    );
  }

  /// 게시글 목록 DTO → Entity 변환
  static CommunityPostListEntity toListEntity(CommunityPostListDto dto) {
    return CommunityPostListEntity(
      posts: dto.items.map(toEntityFromListItem).toList(),
      nextCursor: dto.nextCursor,
      hasMore: dto.hasNext,
    );
  }

  /// 생성 Entity → Request DTO 변환
  static CommunityPostCreateRequestDto toCreateDto(
      CommunityPostCreateEntity entity,
      ) {
    return CommunityPostCreateRequestDto(
      categoryId: entity.categoryId,
      title: entity.title,
      content: entity.content,
      images: entity.images,
    );
  }

  /// 수정 Entity → Request DTO 변환
  static CommunityPostUpdateRequestDto toUpdateDto(
      CommunityPostUpdateEntity entity,
      ) {
    return CommunityPostUpdateRequestDto(
      categoryId: entity.categoryId,
      title: entity.title,
      content: entity.content,
      images: entity.images,
    );
  }

  /// UserDto → UserEntity 변환
  static CommunityUserEntity _toUserEntity(CommunityUserDto dto) {
    return CommunityUserEntity(
      id: dto.userId,
      nickname: dto.nickname,
      profileImageKey: dto.profileImageKey,
    );
  }

  static DateTime _parseDate(String value) {
    if (value.isEmpty) return DateTime.fromMillisecondsSinceEpoch(0);

    // +09:00 같은 오프셋이 있거나 Z 접미사가 있으면 표준 파싱 + toLocal()
    final hasOffset = RegExp(r'[+-]\d{2}:\d{2}$').hasMatch(value);
    final hasZ = value.endsWith('Z') || value.endsWith('z');
    if (hasOffset || hasZ) {
      return DateTime.tryParse(value)?.toLocal() ?? DateTime.fromMillisecondsSinceEpoch(0);
    }

    // 타임존 정보 없으면 UTC로 간주
    return DateTime.tryParse('${value}Z')?.toLocal() ?? DateTime.fromMillisecondsSinceEpoch(0);
  }

  static List<String> _mediaUrls(List<CommunityPostMediaDto> media) {
    return media
        .where((item) => item.url.isNotEmpty)
        .where((item) => item.type.isEmpty || item.type == 'IMAGE')
        .map((item) => item.url)
        .toList();
  }
}
