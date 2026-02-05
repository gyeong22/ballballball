import '../../domain/entity/ticket_entity.dart';
import '../dto/ticket_dto.dart';

/// 티켓 DTO를 Entity로 변환하는 매퍼
class TicketMapper {
  /// TicketDto를 TicketEntity로 변환
  static TicketEntity toEntity(TicketDto dto) {
    return TicketEntity(
      attendanceId: dto.attendanceId,
      verificationId: dto.verificationId,
      gameAt: DateTime.parse(dto.gameAt),
      stadium: dto.stadium,
      homeTeam: dto.homeTeam,
      awayTeam: dto.awayTeam,
      seat: dto.seat,
    );
  }

  /// TicketDto 리스트를 TicketEntity 리스트로 변환
  static List<TicketEntity> toEntityList(List<TicketDto> dtos) {
    return dtos.map(toEntity).toList();
  }
}
