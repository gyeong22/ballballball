
import '../../../domain/detail/entity/companion_detail_entity.dart';
import '../dto/companion_detail_dto.dart';


class CompanionDetailMapper {
  static CompanionDetailEntity toEntity(CompanionDetailDto dto) {
    return CompanionDetailEntity(
      companionId: dto.companionId,
      title: dto.title,
      content: dto.content,
      tagNames: dto.tags.map((tag) => tag.tagName).toList(),
      currentParticipants: dto.currentParticipants,
      maxParticipants: dto.maxParticipants,
      isParticipate: dto.isParticipate,
      profileImg: dto.user.profileImg ?? '',
      userId: dto.user.userId.toString(),
      nickname: dto.user.nickname ?? '익명',
      ageRange: dto.user.ageRange ?? '미공개',
      gender: dto.user.gender ?? '미공개',
      status: dto.status,
      createdAt: dto.createdAt.toLocal(),
    );
  }
}