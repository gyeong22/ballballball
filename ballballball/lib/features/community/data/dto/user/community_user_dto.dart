import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_user_dto.freezed.dart';
part 'community_user_dto.g.dart';

@freezed
class CommunityUserDto with _$CommunityUserDto {
  const factory CommunityUserDto({
    @Default(0) int userId,
    @Default('') String nickname,
    String? profileImageKey,
  }) = _CommunityUserDto;

  factory CommunityUserDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityUserDtoFromJson(json);
}
