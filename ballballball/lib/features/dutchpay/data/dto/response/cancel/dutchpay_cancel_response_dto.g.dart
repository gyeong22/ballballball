// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dutchpay_cancel_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DutchpayCancelResponseDtoImpl _$$DutchpayCancelResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$DutchpayCancelResponseDtoImpl(
      dutchpayId: (json['dutchpayId'] as num).toInt(),
      status: json['status'] as String,
      refundSummary: DutchpayRefundSummaryDto.fromJson(
          json['refundSummary'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$DutchpayCancelResponseDtoImplToJson(
        _$DutchpayCancelResponseDtoImpl instance) =>
    <String, dynamic>{
      'dutchpayId': instance.dutchpayId,
      'status': instance.status,
      'refundSummary': instance.refundSummary,
    };

_$DutchpayRefundSummaryDtoImpl _$$DutchpayRefundSummaryDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$DutchpayRefundSummaryDtoImpl(
      targetCount: (json['targetCount'] as num?)?.toInt() ?? 0,
      canceledCount: (json['canceledCount'] as num?)?.toInt() ?? 0,
      failedCount: (json['failedCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$DutchpayRefundSummaryDtoImplToJson(
        _$DutchpayRefundSummaryDtoImpl instance) =>
    <String, dynamic>{
      'targetCount': instance.targetCount,
      'canceledCount': instance.canceledCount,
      'failedCount': instance.failedCount,
    };
