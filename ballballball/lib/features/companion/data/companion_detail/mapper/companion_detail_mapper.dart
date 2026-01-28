
import '../../../domain/detail/entity/companion_detail_entity.dart';
import '../../companion_list/tag_mapper.dart';
import '../dto/companion_detail_dto.dart';


class CompanionDetailMapper {
  static CompanionDetailEntity toEntity(CompanionDetailDto dto) {
    return CompanionDetailEntity(
      companionId: dto.companionId,
      title: dto.title,
      content: dto.content,
      tags: TagMapper.toEntityList(dto.tags),
      currentParticipants: dto.currentParticipants,
      maxParticipants: dto.maxParticipants,
      isParticipate: dto.isParticipate,
      profileImg: dto.profileImg,
      userId: dto.userId,
      username: dto.username,
      ageGroup: dto.ageGroup,
      gender: dto.gender,
      status: dto.status,
      createdAt: dto.createdAt,
    );
  }
}