import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_comment_create_request_dto.freezed.dart';
part 'community_comment_create_request_dto.g.dart';

@freezed
class CommunityCommentCreateRequestDto with _$CommunityCommentCreateRequestDto {
  const factory CommunityCommentCreateRequestDto({
    required String content,
    int? parentCommentId,
  }) = _CommunityCommentCreateRequestDto;

  factory CommunityCommentCreateRequestDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityCommentCreateRequestDtoFromJson(json);
}
