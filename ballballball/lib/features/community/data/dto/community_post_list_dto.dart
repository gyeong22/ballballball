import 'package:freezed_annotation/freezed_annotation.dart';

import 'community_post_dto.dart';

part 'community_post_list_dto.freezed.dart';
part 'community_post_list_dto.g.dart';

@freezed
class CommunityPostListDto with _$CommunityPostListDto {
  const factory CommunityPostListDto({
    @Default([]) List<CommunityPostDto> items,
    String? nextCursor,
    @Default(false) bool hasMore,
  }) = _CommunityPostListDto;

  factory CommunityPostListDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityPostListDtoFromJson(json);
}
