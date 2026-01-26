
import '../../domain/companion_list/companion_list_entity.dart';
import '../../domain/companion_list/companion_category.dart';
import '../../domain/companion_list/companion_status.dart';
import 'companion_list_dto.dart';

/// CompanionDto ↔ CompanionEntity 변환
class CompanionMapper {
  /// DTO → Entity 변환
  static CompanionEntity toEntity(CompanionDto dto) {
    return CompanionEntity(
      id: dto.companionId,
      hostUserId: dto.hostUserId,
      category: CompanionCategory.fromApiString(dto.category),
      title: dto.title,
      content: dto.content,
      maxParticipants: dto.maxParticipants,
      status: CompanionStatus.fromApiString(dto.status),
      createdAt: _parseDateTime(dto.createdAt),
    );
  }

  /// DTO List → Entity List 변환
  static List<CompanionEntity> toEntityList(List<CompanionDto> dtos) {
    return dtos.map((dto) => toEntity(dto)).toList();
  }

  /// Entity → DTO 변환 (생성/수정 시 사용)
  static CompanionDto fromEntity(CompanionEntity entity) {
    return CompanionDto(
      companionId: entity.id,
      hostUserId: entity.hostUserId,
      category: entity.category.toApiString(),
      title: entity.title,
      content: entity.content,
      maxParticipants: entity.maxParticipants,
      status: entity.status.toApiString(),
      createdAt: entity.createdAt.toIso8601String(),
    );
  }

  // ============= Private 헬퍼 메서드 =============

  /// DateTime 파싱 (안전하게)
  static DateTime _parseDateTime(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) {
      // createdAt이 없으면 현재 시간 사용
      return DateTime.now();
    }

    try {
      return DateTime.parse(dateStr);
    } catch (e) {
      // 파싱 실패 시 현재 시간 사용
      return DateTime.now();
    }
  }
}