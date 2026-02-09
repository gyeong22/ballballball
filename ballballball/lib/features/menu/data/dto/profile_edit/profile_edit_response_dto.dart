import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_edit_response_dto.freezed.dart';
part 'profile_edit_response_dto.g.dart';

@freezed
class ProfileEditResponseDto with _$ProfileEditResponseDto {
  const factory ProfileEditResponseDto({
    String? profileImageUrl,
    String? nickname,
    String? comment,
  }) = _ProfileEditResponseDto;

  factory ProfileEditResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileEditResponseDtoFromJson(json);
}
