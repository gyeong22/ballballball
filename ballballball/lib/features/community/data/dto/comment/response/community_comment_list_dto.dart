import 'package:freezed_annotation/freezed_annotation.dart';

import 'community_comment_dto.dart';

part 'community_comment_list_dto.freezed.dart';
part 'community_comment_list_dto.g.dart';

@freezed
class CommunityCommentListDto with _$CommunityCommentListDto {
  const factory CommunityCommentListDto({
    @Default([]) List<CommunityCommentDto> items,
    int? nextCursor,
    @Default(false) bool hasNext,
  }) = _CommunityCommentListDto;

  factory CommunityCommentListDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityCommentListDtoFromJson(json);
}
