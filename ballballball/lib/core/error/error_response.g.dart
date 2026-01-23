// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApiErrorResponseImpl _$$ApiErrorResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$ApiErrorResponseImpl(
      success: json['success'] as bool,
      code: json['code'] as String,
      message: json['message'] as String,
      data: json['data'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$ApiErrorResponseImplToJson(
        _$ApiErrorResponseImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': instance.message,
      'data': instance.data,
    };

_$ValidationErrorDataImpl _$$ValidationErrorDataImplFromJson(
        Map<String, dynamic> json) =>
    _$ValidationErrorDataImpl(
      field: json['field'] as String,
      error: json['error'] as String,
    );

Map<String, dynamic> _$$ValidationErrorDataImplToJson(
        _$ValidationErrorDataImpl instance) =>
    <String, dynamic>{
      'field': instance.field,
      'error': instance.error,
    };
