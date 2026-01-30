import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_post_category_dto.freezed.dart';
part 'community_post_category_dto.g.dart';

@freezed
class CommunityPostCategoryDto with _$CommunityPostCategoryDto {
  const factory CommunityPostCategoryDto({
    @Default(0) int id,
    @Default('') String name,
  }) = _CommunityPostCategoryDto;

  factory CommunityPostCategoryDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityPostCategoryDtoFromJson(json);
}
