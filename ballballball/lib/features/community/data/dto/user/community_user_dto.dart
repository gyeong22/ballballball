import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_user_dto.freezed.dart';
part 'community_user_dto.g.dart';

Object? _readProfileImageKey(Map<dynamic, dynamic> json, String key) {
  return json['profileImg'] ?? json['profileImageKey'];
}

@freezed
class CommunityUserDto with _$CommunityUserDto {
  const factory CommunityUserDto({
    @Default(0) int userId,
    @Default('') String nickname,
    @JsonKey(name: 'profileImg', readValue: _readProfileImageKey)
    String? profileImageKey,
  }) = _CommunityUserDto;

  factory CommunityUserDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityUserDtoFromJson(json);
}
