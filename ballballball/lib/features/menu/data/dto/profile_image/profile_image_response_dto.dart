import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_image_response_dto.freezed.dart';
part 'profile_image_response_dto.g.dart';

@freezed
class ProfileImageResponseDto with _$ProfileImageResponseDto {
  const factory ProfileImageResponseDto({
    String? key,
    String? url,
  }) = _ProfileImageResponseDto;

  factory ProfileImageResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileImageResponseDtoFromJson(json);
}
