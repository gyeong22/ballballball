import '../../domain/entity/community_comment_create_entity.dart';
import '../../domain/entity/community_comment_entity.dart';
import '../../domain/entity/community_comment_list_entity.dart';
import '../../domain/entity/community_comment_update_entity.dart';
import '../../domain/entity/community_user_entity.dart';
import '../dto/comment/request/community_comment_create_request_dto.dart';
import '../dto/comment/request/community_comment_update_request_dto.dart';
import '../dto/comment/response/community_comment_dto.dart';
import '../dto/comment/response/community_comment_list_dto.dart';
import '../dto/user/community_user_dto.dart';

class CommunityCommentMapper {
  const CommunityCommentMapper._();

  static CommunityCommentEntity toEntity(CommunityCommentDto dto) {
    return CommunityCommentEntity(
      id: dto.commentId,
      postId: dto.postId,
      author: _toUserEntity(dto.author),
      content: dto.content,
      status: dto.status,
      likeCount: dto.likeCount,
      isLiked: dto.isLiked,
      createdAt: _parseDate(dto.createdAt),
      updatedAt: _parseDate(dto.updatedAt),
      editedAt: dto.editedAt != null
          ? _parseDate(dto.editedAt!)
          : dto.edited
              ? _parseDate(dto.updatedAt)
              : null,
    );
  }

  static CommunityCommentListEntity toListEntity(CommunityCommentListDto dto) {
    return CommunityCommentListEntity(
      comments: dto.items.map(toEntity).toList(),
      nextCursor: dto.nextCursor,
      hasMore: dto.hasNext,
    );
  }

  static CommunityCommentCreateRequestDto toCreateDto(
      CommunityCommentCreateEntity entity,
      ) {
    return CommunityCommentCreateRequestDto(
      content: entity.content,
    );
  }

  static CommunityCommentUpdateRequestDto toUpdateDto(
      CommunityCommentUpdateEntity entity,
      ) {
    return CommunityCommentUpdateRequestDto(
      content: entity.content,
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
}
