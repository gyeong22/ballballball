// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_verification_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TicketVerificationCreateDto _$TicketVerificationCreateDtoFromJson(
        Map<String, dynamic> json) =>
    TicketVerificationCreateDto(
      verificationId: json['verificationId'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$TicketVerificationCreateDtoToJson(
        TicketVerificationCreateDto instance) =>
    <String, dynamic>{
      'verificationId': instance.verificationId,
      'status': instance.status,
    };

TicketVerificationResultDto _$TicketVerificationResultDtoFromJson(
        Map<String, dynamic> json) =>
    TicketVerificationResultDto(
      verificationId: json['verificationId'] as String,
      status: json['status'] as String,
      reasonCode: json['reasonCode'] as String?,
      scoresJson: json['scoresJson'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$TicketVerificationResultDtoToJson(
        TicketVerificationResultDto instance) =>
    <String, dynamic>{
      'verificationId': instance.verificationId,
      'status': instance.status,
      'reasonCode': instance.reasonCode,
      'scoresJson': instance.scoresJson,
    };
