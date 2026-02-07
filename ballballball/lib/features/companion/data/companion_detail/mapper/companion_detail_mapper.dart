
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
      ageRange: _formatAgeRange(dto.user.ageRange),
      gender: _formatGender(dto.user.gender),
      status: dto.status,
      createdAt: dto.createdAt.toLocal(),
    );
  }

  static String _formatAgeRange(String? raw) {
    if (raw == null || raw.isEmpty) return '미공개';
    final match = RegExp(r'^(\d+)').firstMatch(raw);
    if (match != null) return '${match.group(1)}대';
    return raw;
  }

  static String _formatGender(String? raw) {
    if (raw == null || raw.isEmpty) return '미공개';
    switch (raw.toUpperCase()) {
      case 'M':
      case 'MALE':
        return '남성';
      case 'F':
      case 'FEMALE':
        return '여성';
      default:
        return raw;
    }
  }
}