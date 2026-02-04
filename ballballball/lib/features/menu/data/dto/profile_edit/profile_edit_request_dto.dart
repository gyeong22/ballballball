import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_edit_request_dto.freezed.dart';
part 'profile_edit_request_dto.g.dart';

@freezed
class ProfileEditRequestDto with _$ProfileEditRequestDto {
  const factory ProfileEditRequestDto({
    String? nickname,
    String? comment,
  }) = _ProfileEditRequestDto;

  factory ProfileEditRequestDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileEditRequestDtoFromJson(json);
}
