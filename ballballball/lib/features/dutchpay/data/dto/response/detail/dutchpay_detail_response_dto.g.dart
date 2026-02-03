// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dutchpay_detail_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DutchpayDetailResponseDtoImpl _$$DutchpayDetailResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$DutchpayDetailResponseDtoImpl(
      dutchpayId: (json['dutchpayId'] as num).toInt(),
      companionId: (json['companionId'] as num).toInt(),
      createdBy: (json['createdBy'] as num).toInt(),
      title: json['title'] as String,
      totalAmount: (json['totalAmount'] as num).toInt(),
      status: json['status'] as String,
      expiresAt: json['expiresAt'] as String?,
      createdAt: json['createdAt'] as String,
      progress: DutchpayProgressDto.fromJson(
          json['progress'] as Map<String, dynamic>),
      splits: (json['splits'] as List<dynamic>)
          .map((e) => DutchpaySplitDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      payments: (json['payments'] as List<dynamic>)
          .map((e) => DutchpayPaymentDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      me: DutchpayMeDto.fromJson(json['me'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$DutchpayDetailResponseDtoImplToJson(
        _$DutchpayDetailResponseDtoImpl instance) =>
    <String, dynamic>{
      'dutchpayId': instance.dutchpayId,
      'companionId': instance.companionId,
      'createdBy': instance.createdBy,
      'title': instance.title,
      'totalAmount': instance.totalAmount,
      'status': instance.status,
      'expiresAt': instance.expiresAt,
      'createdAt': instance.createdAt,
      'progress': instance.progress,
      'splits': instance.splits,
      'payments': instance.payments,
      'me': instance.me,
    };

_$DutchpayProgressDtoImpl _$$DutchpayProgressDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$DutchpayProgressDtoImpl(
      paidCount: (json['paidCount'] as num).toInt(),
      totalCount: (json['totalCount'] as num).toInt(),
      paidAmount: (json['paidAmount'] as num).toInt(),
    );

Map<String, dynamic> _$$DutchpayProgressDtoImplToJson(
        _$DutchpayProgressDtoImpl instance) =>
    <String, dynamic>{
      'paidCount': instance.paidCount,
      'totalCount': instance.totalCount,
      'paidAmount': instance.paidAmount,
    };

_$DutchpaySplitDtoImpl _$$DutchpaySplitDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$DutchpaySplitDtoImpl(
      userId: (json['userId'] as num).toInt(),
      amount: (json['amount'] as num).toInt(),
    );

Map<String, dynamic> _$$DutchpaySplitDtoImplToJson(
        _$DutchpaySplitDtoImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'amount': instance.amount,
    };

_$DutchpayPaymentDtoImpl _$$DutchpayPaymentDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$DutchpayPaymentDtoImpl(
      userId: (json['userId'] as num).toInt(),
      status: json['status'] as String,
      paidAt: json['approvedAt'] as String?,
    );

Map<String, dynamic> _$$DutchpayPaymentDtoImplToJson(
        _$DutchpayPaymentDtoImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'status': instance.status,
      'approvedAt': instance.paidAt,
    };

_$DutchpayMeDtoImpl _$$DutchpayMeDtoImplFromJson(Map<String, dynamic> json) =>
    _$DutchpayMeDtoImpl(
      userId: (json['userId'] as num).toInt(),
      amount: (json['amount'] as num).toInt(),
      status: json['status'] as String,
    );

Map<String, dynamic> _$$DutchpayMeDtoImplToJson(_$DutchpayMeDtoImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'amount': instance.amount,
      'status': instance.status,
    };
