
import 'package:ballballball/features/companion/data/companion_list/companion_list_dto.dart';
import 'package:ballballball/features/companion/data/companion_list/companion_list_mapper.dart';
import 'package:ballballball/features/companion/domain/companion_list/companion_category.dart';
import 'package:ballballball/features/companion/domain/companion_list/companion_status.dart';
import 'package:flutter_test/flutter_test.dart';



void main() {
  group('CompanionMapper', () {
    test('toEntity converts DTO to Entity correctly', () {
      // Given
      final dto = CompanionDto(
        companionId: 1,
        hostUserId: '123',
        category: 'MOVE',
        title: '야구장 같이 가요',
        content: '오늘 경기 직관하실 분',
        maxParticipants: 4,
        status: 'OPEN',
        createdAt: '2026-01-23T10:00:00Z',
      );

      // When
      final entity = CompanionMapper.toEntity(dto);

      // Then
      expect(entity.id, 1);
      expect(entity.hostUserId, '123');
      expect(entity.category, CompanionCategory.move);
      expect(entity.title, '야구장 같이 가요');
      expect(entity.status, CompanionStatus.open);
    });
  });
}