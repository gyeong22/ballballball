// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dutchpay_create_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DutchpayCreateRequestDtoImpl _$$DutchpayCreateRequestDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$DutchpayCreateRequestDtoImpl(
      title: json['title'] as String,
      expiresAt: json['expiresAt'] as String?,
      payments: (json['payments'] as List<dynamic>)
          .map((e) =>
              DutchpayPaymentRequestDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$DutchpayCreateRequestDtoImplToJson(
        _$DutchpayCreateRequestDtoImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'expiresAt': instance.expiresAt,
      'payments': instance.payments,
    };

_$DutchpayPaymentRequestDtoImpl _$$DutchpayPaymentRequestDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$DutchpayPaymentRequestDtoImpl(
      userId: (json['userId'] as num).toInt(),
      amount: (json['amount'] as num).toInt(),
    );

Map<String, dynamic> _$$DutchpayPaymentRequestDtoImplToJson(
        _$DutchpayPaymentRequestDtoImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'amount': instance.amount,
    };
