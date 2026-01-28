import 'package:freezed_annotation/freezed_annotation.dart';

import '../user/community_user_dto.dart';

part 'community_comment_dto.freezed.dart';
part 'community_comment_dto.g.dart';

@freezed
class CommunityCommentDto with _$CommunityCommentDto {
  const factory CommunityCommentDto({
    @Default(0) int id,
    @Default(0) int postId,
    @Default(CommunityUserDto()) CommunityUserDto author,
    @Default('') String content,
    @Default(0) int likeCount,
    @Default(false) bool isLiked,
    int? parentCommentId,
    @Default('') String createdAt,
    @Default('') String updatedAt,
  }) = _CommunityCommentDto;

  factory CommunityCommentDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityCommentDtoFromJson(json);
}
