import 'package:freezed_annotation/freezed_annotation.dart';

import '../../user/community_user_dto.dart';

part 'community_comment_dto.freezed.dart';
part 'community_comment_dto.g.dart';

/// 댓글 응답 DTO
@freezed
class CommunityCommentDto with _$CommunityCommentDto {
  const factory CommunityCommentDto({
    @Default(0) int commentId,
    @Default(0) int postId,
    @Default(CommunityUserDto()) CommunityUserDto author,
    @Default('') String content,
    @Default('ACTIVE') String status,
    @Default(0) int likeCount,
    @Default(false) @JsonKey(name: 'likedByMe') bool isLiked,
    @Default('') String createdAt,
    @Default('') String updatedAt,
    String? editedAt,
    @Default(false) bool edited,
  }) = _CommunityCommentDto;

  factory CommunityCommentDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityCommentDtoFromJson(json);
}
