import 'package:freezed_annotation/freezed_annotation.dart';

part 'ticket_dto.freezed.dart';
part 'ticket_dto.g.dart';

/// 티켓 DTO
@freezed
class TicketDto with _$TicketDto {
  const factory TicketDto({
    required int attendanceId,
    required String verificationId,
    required String gameAt,
    required String stadium,
    required String homeTeam,
    required String awayTeam,
    required String seat,
  }) = _TicketDto;

  factory TicketDto.fromJson(Map<String, dynamic> json) =>
      _$TicketDtoFromJson(json);
}

/// 티켓 목록 응답 DTO
@freezed
class TicketListResponseDto with _$TicketListResponseDto {
  const factory TicketListResponseDto({
    required List<TicketDto> tickets,
  }) = _TicketListResponseDto;

  factory TicketListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$TicketListResponseDtoFromJson(json);
}
