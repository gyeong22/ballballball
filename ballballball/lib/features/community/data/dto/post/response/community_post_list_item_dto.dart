import 'package:freezed_annotation/freezed_annotation.dart';

import '../../user/community_user_dto.dart';
import '../common/community_post_category_dto.dart';
import '../common/community_post_stats_dto.dart';

part 'community_post_list_item_dto.freezed.dart';
part 'community_post_list_item_dto.g.dart';

/// 게시글 목록 조회 시 반환되는 아이템 DTO
@freezed
class CommunityPostListItemDto with _$CommunityPostListItemDto {
  const factory CommunityPostListItemDto({
    @Default(0) int postId,
    @Default(CommunityPostCategoryDto()) CommunityPostCategoryDto category,
    @Default('') String title,
    @Default('') String preview,
    @Default(CommunityUserDto()) CommunityUserDto author,
    String? thumbnailUrl,
    @Default(CommunityPostStatsDto()) CommunityPostStatsDto stats,
    String? myReaction,
    @Default('') String createdAt,
    @Default('') String updatedAt,
  }) = _CommunityPostListItemDto;

  factory CommunityPostListItemDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityPostListItemDtoFromJson(json);
}
