import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_post_create_request_dto.freezed.dart';
part 'community_post_create_request_dto.g.dart';

@freezed
class CommunityPostCreateRequestDto with _$CommunityPostCreateRequestDto {
  const factory CommunityPostCreateRequestDto({
    required String title,
    required String content,
    required String category,
    @Default([]) List<String> images,
  }) = _CommunityPostCreateRequestDto;

  factory CommunityPostCreateRequestDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityPostCreateRequestDtoFromJson(json);
}
