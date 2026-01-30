// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'application_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApplicationListResponseDtoImpl _$$ApplicationListResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ApplicationListResponseDtoImpl(
      success: json['success'] as bool,
      code: json['code'] as String?,
      message: json['message'] as String?,
      data:
          ApplicationListDataDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ApplicationListResponseDtoImplToJson(
        _$ApplicationListResponseDtoImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': instance.message,
      'data': instance.data,
    };

_$ApplicationListDataDtoImpl _$$ApplicationListDataDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ApplicationListDataDtoImpl(
      applications: (json['applications'] as List<dynamic>)
          .map(
              (e) => ApplicationListItemDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ApplicationListDataDtoImplToJson(
        _$ApplicationListDataDtoImpl instance) =>
    <String, dynamic>{
      'applications': instance.applications,
    };

_$ApplicationListItemDtoImpl _$$ApplicationListItemDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ApplicationListItemDtoImpl(
      userId: (json['userId'] as num).toInt(),
      nickname: json['nickname'] as String,
      profileImageUrl: json['profileImageUrl'] as String?,
      applicationId: (json['applicationId'] as num?)?.toInt() ?? 0,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$ApplicationListItemDtoImplToJson(
        _$ApplicationListItemDtoImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'nickname': instance.nickname,
      'profileImageUrl': instance.profileImageUrl,
      'applicationId': instance.applicationId,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
