import 'package:freezed_annotation/freezed_annotation.dart';


part 'user_dto.freezed.dart';
part 'user_dto.g.dart';

@freezed
class UserDto with _$UserDto {
  const factory UserDto({
    @JsonKey(name: 'profileImageKey')
    String? profileImageUrl,
    String? nickname,
    String? email,
    String? comment,
    double? companionTemperature,
    String? favoriteTeam,
    int? gameCount,
    int? companionCount,
    bool? canEdit,
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, dynamic> json) => _$UserDtoFromJson(json);
}
