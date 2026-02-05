import 'package:freezed_annotation/freezed_annotation.dart';

part 'presigned_url_request_dto.freezed.dart';
part 'presigned_url_request_dto.g.dart';

@freezed
class PresignedUrlRequestDto with _$PresignedUrlRequestDto {
  const factory PresignedUrlRequestDto({
    required String contentType,
    required String folder,
  }) = _PresignedUrlRequestDto;

  factory PresignedUrlRequestDto.fromJson(Map<String, dynamic> json) =>
      _$PresignedUrlRequestDtoFromJson(json);
}
