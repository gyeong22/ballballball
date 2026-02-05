// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presigned_url_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PresignedUrlResponseDtoImpl _$$PresignedUrlResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$PresignedUrlResponseDtoImpl(
      key: json['key'] as String?,
      uploadUrl: json['uploadUrl'] as String?,
      expiresInSeconds: (json['expiresInSeconds'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$PresignedUrlResponseDtoImplToJson(
        _$PresignedUrlResponseDtoImpl instance) =>
    <String, dynamic>{
      'key': instance.key,
      'uploadUrl': instance.uploadUrl,
      'expiresInSeconds': instance.expiresInSeconds,
    };
