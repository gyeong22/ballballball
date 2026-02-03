// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dutchpay_summary_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DutchpaySummaryResponseDtoImpl _$$DutchpaySummaryResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$DutchpaySummaryResponseDtoImpl(
      dutchpayId: (json['dutchpayId'] as num).toInt(),
      title: json['title'] as String,
      totalAmount: (json['totalAmount'] as num).toInt(),
      status: json['status'] as String,
      expiresAt: json['expiresAt'] as String?,
      createdAt: json['createdAt'] as String,
      myAmount: (json['myAmount'] as num).toInt(),
      myPaymentStatus: json['myPaymentStatus'] as String,
      paidCount: (json['paidCount'] as num).toInt(),
      totalCount: (json['totalCount'] as num).toInt(),
    );

Map<String, dynamic> _$$DutchpaySummaryResponseDtoImplToJson(
        _$DutchpaySummaryResponseDtoImpl instance) =>
    <String, dynamic>{
      'dutchpayId': instance.dutchpayId,
      'title': instance.title,
      'totalAmount': instance.totalAmount,
      'status': instance.status,
      'expiresAt': instance.expiresAt,
      'createdAt': instance.createdAt,
      'myAmount': instance.myAmount,
      'myPaymentStatus': instance.myPaymentStatus,
      'paidCount': instance.paidCount,
      'totalCount': instance.totalCount,
    };
