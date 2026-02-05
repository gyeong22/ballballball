// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presigned_url_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PresignedUrlRequestDtoImpl _$$PresignedUrlRequestDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$PresignedUrlRequestDtoImpl(
      contentType: json['contentType'] as String,
      folder: json['folder'] as String,
    );

Map<String, dynamic> _$$PresignedUrlRequestDtoImplToJson(
        _$PresignedUrlRequestDtoImpl instance) =>
    <String, dynamic>{
      'contentType': instance.contentType,
      'folder': instance.folder,
    };
