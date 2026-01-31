// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dutchpay_confirm_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DutchpayConfirmResponseDtoImpl _$$DutchpayConfirmResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$DutchpayConfirmResponseDtoImpl(
      paymentStatus: json['paymentStatus'] as String,
      dutchpayStatus: json['dutchpayStatus'] as String,
      approvedAt: json['approvedAt'] as String?,
    );

Map<String, dynamic> _$$DutchpayConfirmResponseDtoImplToJson(
        _$DutchpayConfirmResponseDtoImpl instance) =>
    <String, dynamic>{
      'paymentStatus': instance.paymentStatus,
      'dutchpayStatus': instance.dutchpayStatus,
      'approvedAt': instance.approvedAt,
    };
