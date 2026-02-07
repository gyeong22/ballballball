
import '../../domain/companion_list/companion_list_entity.dart';
import '../../domain/companion_list/companion_status.dart';
import 'companion_list_dto.dart';

/// CompanionDto ↔ CompanionEntity 변환
class CompanionMapper {
  /// DTO → Entity 변환
  static CompanionEntity toEntity(CompanionDto dto) {
    return CompanionEntity(
      id: dto.companionId,
      title: dto.title,
      content: dto.content,
      tagNames: dto.tags.map((tag) => tag.tagName).toList(),
      currentParticipants: dto.currentParticipants,
      maxParticipants: dto.maxParticipants,
      profileImg: dto.user.profileImg ?? '',
      userId: dto.user.userId.toString(),
      nickname: dto.user.nickname ?? '익명',
      ageRange: dto.user.ageRange ?? '미공개',
      gender: dto.user.gender ?? '미공개',
      status: CompanionStatus.fromApiString(dto.status),
      createdAt: dto.createdAt?.toLocal(),
    );
  }

  /// DTO List → Entity List 변환 (최신순 정렬)
  static List<CompanionEntity> toEntityList(List<CompanionDto> dtos) {
    final entities = dtos.map((dto) => toEntity(dto)).toList();
    // 최신순 정렬 (createdAt이 null인 경우 맨 뒤로)
    entities.sort((a, b) {
      if (a.createdAt == null && b.createdAt == null) return 0;
      if (a.createdAt == null) return 1;
      if (b.createdAt == null) return -1;
      return b.createdAt!.compareTo(a.createdAt!);
    });
    return entities;
  }
}