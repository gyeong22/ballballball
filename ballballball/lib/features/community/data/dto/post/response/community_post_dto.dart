import 'package:freezed_annotation/freezed_annotation.dart';

import '../../user/community_user_dto.dart';
import '../common/community_post_category_dto.dart';
import '../common/community_post_stats_dto.dart';
import 'community_post_media_dto.dart';

part 'community_post_dto.freezed.dart';
part 'community_post_dto.g.dart';

/// 게시글 상세/작성/수정 응답 DTO
@freezed
class CommunityPostDto with _$CommunityPostDto {
  const factory CommunityPostDto({
    @Default(0) int postId,
    @Default(CommunityUserDto()) CommunityUserDto author,
    @Default(CommunityPostCategoryDto()) CommunityPostCategoryDto category,
    @Default('') String title,
    @Default('') String content,
    @Default([]) List<CommunityPostMediaDto> media,
    @Default('ACTIVE') String status,
    @Default(CommunityPostStatsDto()) CommunityPostStatsDto stats,
    String? myReaction,
    @Default('') String createdAt,
    @Default('') String updatedAt,
  }) = _CommunityPostDto;

  factory CommunityPostDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityPostDtoFromJson(json);
}
