// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dutchpay_create_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DutchpayCreateResponseDtoImpl _$$DutchpayCreateResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$DutchpayCreateResponseDtoImpl(
      dutchpayId: (json['dutchpayId'] as num).toInt(),
      status: json['status'] as String,
      totalAmount: (json['totalAmount'] as num).toInt(),
      expiresAt: json['expiresAt'] as String?,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$$DutchpayCreateResponseDtoImplToJson(
        _$DutchpayCreateResponseDtoImpl instance) =>
    <String, dynamic>{
      'dutchpayId': instance.dutchpayId,
      'status': instance.status,
      'totalAmount': instance.totalAmount,
      'expiresAt': instance.expiresAt,
      'createdAt': instance.createdAt,
    };
