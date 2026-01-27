import '../../domain/companion_list/tag_entity.dart';
import 'tag_dto.dart';

/// TagDto ↔ TagEntity 변환
class TagMapper {
  /// DTO → Entity 변환
  static TagEntity toEntity(TagDto dto) {
    return TagEntity(
      id: dto.tagId,
      name: dto.tagName,
    );
  }

  /// DTO List → Entity List 변환
  static List<TagEntity> toEntityList(List<TagDto> dtos) {
    return dtos.map((dto) => toEntity(dto)).toList();
  }

  /// Entity → DTO 변환
  static TagDto fromEntity(TagEntity entity) {
    return TagDto(
      tagId: entity.id,
      tagName: entity.name,
    );
  }
}
