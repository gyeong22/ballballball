import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_image_request_dto.freezed.dart';
part 'profile_image_request_dto.g.dart';

@freezed
class ProfileImageRequestDto with _$ProfileImageRequestDto {
  const factory ProfileImageRequestDto({
    required String key,
  }) = _ProfileImageRequestDto;

  factory ProfileImageRequestDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileImageRequestDtoFromJson(json);
}
