// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dutchpay_confirm_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DutchpayConfirmRequestDtoImpl _$$DutchpayConfirmRequestDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$DutchpayConfirmRequestDtoImpl(
      paymentKey: json['paymentKey'] as String,
      orderId: json['orderId'] as String,
      amount: (json['amount'] as num).toInt(),
    );

Map<String, dynamic> _$$DutchpayConfirmRequestDtoImplToJson(
        _$DutchpayConfirmRequestDtoImpl instance) =>
    <String, dynamic>{
      'paymentKey': instance.paymentKey,
      'orderId': instance.orderId,
      'amount': instance.amount,
    };
