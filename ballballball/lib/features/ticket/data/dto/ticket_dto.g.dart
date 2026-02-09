// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TicketDtoImpl _$$TicketDtoImplFromJson(Map<String, dynamic> json) =>
    _$TicketDtoImpl(
      attendanceId: (json['attendanceId'] as num).toInt(),
      verificationId: json['verificationId'] as String,
      gameAt: json['gameAt'] as String,
      stadium: json['stadium'] as String?,
      homeTeam: json['homeTeam'] as String?,
      awayTeam: json['awayTeam'] as String?,
      seat: json['seat'] as String,
    );

Map<String, dynamic> _$$TicketDtoImplToJson(_$TicketDtoImpl instance) =>
    <String, dynamic>{
      'attendanceId': instance.attendanceId,
      'verificationId': instance.verificationId,
      'gameAt': instance.gameAt,
      'stadium': instance.stadium,
      'homeTeam': instance.homeTeam,
      'awayTeam': instance.awayTeam,
      'seat': instance.seat,
    };

_$TicketListResponseDtoImpl _$$TicketListResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$TicketListResponseDtoImpl(
      tickets: (json['tickets'] as List<dynamic>)
          .map((e) => TicketDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TicketListResponseDtoImplToJson(
        _$TicketListResponseDtoImpl instance) =>
    <String, dynamic>{
      'tickets': instance.tickets,
    };
