import 'package:freezed_annotation/freezed_annotation.dart';

import '../user/community_user_dto.dart';

part 'community_post_dto.freezed.dart';
part 'community_post_dto.g.dart';

@freezed
class CommunityPostDto with _$CommunityPostDto {
  const factory CommunityPostDto({
    @Default(0) int id,
    @Default('') String title,
    @Default('') String content,
    @Default('') String category,
    @Default([]) List<String> images,
    @Default(CommunityUserDto()) CommunityUserDto author,
    @Default(0) int viewCount,
    @Default(0) int commentCount,
    @Default(0) int likeCount,
    @Default(0) int dislikeCount,
    String? myReaction,
    @Default('') String createdAt,
    @Default('') String updatedAt,
  }) = _CommunityPostDto;

  factory CommunityPostDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityPostDtoFromJson(json);
}
