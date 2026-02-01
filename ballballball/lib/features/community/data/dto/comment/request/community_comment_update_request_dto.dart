import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_comment_update_request_dto.freezed.dart';
part 'community_comment_update_request_dto.g.dart';

@freezed
class CommunityCommentUpdateRequestDto with _$CommunityCommentUpdateRequestDto {
  const factory CommunityCommentUpdateRequestDto({
    required String content,
  }) = _CommunityCommentUpdateRequestDto;

  factory CommunityCommentUpdateRequestDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityCommentUpdateRequestDtoFromJson(json);
}
