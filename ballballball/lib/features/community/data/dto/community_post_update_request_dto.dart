import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_post_update_request_dto.freezed.dart';
part 'community_post_update_request_dto.g.dart';

@freezed
class CommunityPostUpdateRequestDto with _$CommunityPostUpdateRequestDto {
  const factory CommunityPostUpdateRequestDto({
    String? title,
    String? content,
    String? category,
    List<String>? images,
  }) = _CommunityPostUpdateRequestDto;

  factory CommunityPostUpdateRequestDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityPostUpdateRequestDtoFromJson(json);
}
