import 'package:freezed_annotation/freezed_annotation.dart';

part 'presigned_url_response_dto.freezed.dart';
part 'presigned_url_response_dto.g.dart';

@freezed
class PresignedUrlResponseDto with _$PresignedUrlResponseDto {
  const factory PresignedUrlResponseDto({
    String? key,
    String? uploadUrl,
    int? expiresInSeconds,
  }) = _PresignedUrlResponseDto;

  factory PresignedUrlResponseDto.fromJson(Map<String, dynamic> json) =>
      _$PresignedUrlResponseDtoFromJson(json);
}
