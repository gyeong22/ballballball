// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'companion_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CompanionResponseDtoImpl _$$CompanionResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CompanionResponseDtoImpl(
      companions: (json['companions'] as List<dynamic>)
          .map((e) => CompanionDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num?)?.toInt() ?? 0,
      totalPages: (json['totalPages'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$$CompanionResponseDtoImplToJson(
        _$CompanionResponseDtoImpl instance) =>
    <String, dynamic>{
      'companions': instance.companions,
      'page': instance.page,
      'totalPages': instance.totalPages,
    };

_$ApiResponseDtoImpl<T> _$$ApiResponseDtoImplFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    _$ApiResponseDtoImpl<T>(
      success: json['success'] as bool,
      code: json['code'] as String,
      message: json['message'] as String?,
      data: fromJsonT(json['data']),
    );

Map<String, dynamic> _$$ApiResponseDtoImplToJson<T>(
  _$ApiResponseDtoImpl<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': instance.message,
      'data': toJsonT(instance.data),
    };
