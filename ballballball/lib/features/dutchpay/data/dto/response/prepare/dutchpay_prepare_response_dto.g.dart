// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dutchpay_prepare_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DutchpayPrepareResponseDtoImpl _$$DutchpayPrepareResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$DutchpayPrepareResponseDtoImpl(
      orderId: json['orderId'] as String,
      amount: (json['amount'] as num).toInt(),
    );

Map<String, dynamic> _$$DutchpayPrepareResponseDtoImplToJson(
        _$DutchpayPrepareResponseDtoImpl instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'amount': instance.amount,
    };
