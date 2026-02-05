
import 'package:ballballball/features/companion/data/companion_list/companion_list_dto.dart';
import 'package:ballballball/features/companion/data/companion_list/companion_list_mapper.dart';
import 'package:ballballball/features/companion/data/companion_list/tag_dto.dart';
import 'package:ballballball/features/companion/data/companion_list/user_summary_dto.dart';
import 'package:ballballball/features/companion/domain/companion_list/companion_status.dart';
import 'package:flutter_test/flutter_test.dart';



void main() {
  group('CompanionMapper', () {
    test('toEntity converts DTO to Entity correctly', () {
      // Given
      const dto = CompanionDto(
        companionId: 1,
        title: '야구장 같이 가요',
        content: '오늘 경기 직관하실 분',
        tags: [
          TagDto(tagId: 1, tagName: '직관'),
          TagDto(tagId: 2, tagName: '20대'),
        ],
        currentParticipants: 2,
        maxParticipants: 4,
        isParticipate: false,
        status: 'OPEN',
        user: UserSummaryDto(
          userId: 123,
          profileImg: 'https://picsum.photos/200',
          nickname: '야구러버',
          ageRange: '20대',
          gender: '여자',
        ),
      );

      // When
      final entity = CompanionMapper.toEntity(dto);

      // Then
      expect(entity.id, 1);
      expect(entity.userId, '123');
      expect(entity.title, '야구장 같이 가요');
      expect(entity.currentParticipants, 2);
      expect(entity.maxParticipants, 4);
      expect(entity.participantsDisplay, '2/4명');
      expect(entity.status, CompanionStatus.open);
      expect(entity.tagNames.length, 2);
      expect(entity.tagNames, ['직관', '20대']);
    });
  });
}
