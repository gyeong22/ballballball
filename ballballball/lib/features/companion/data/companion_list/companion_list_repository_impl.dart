import '../../domain/companion_list/companion_category.dart';
import '../../domain/companion_list/companion_list_entity.dart';
import '../../domain/companion_list/companion_list_repository.dart';
import 'companion_list_mapper.dart';
import 'data_source/companion_data_source.dart';

/// 동행 Repository 구현
class CompanionRepositoryImpl implements CompanionRepository {
  final CompanionDataSource _dataSource;

  CompanionRepositoryImpl(this._dataSource);

  @override
  Future<List<CompanionEntity>> getCompanions({
    required int page,
    int size = 20,
    CompanionCategory? category,
    String? search,
  }) async {
    try {
      // Category Enum → API String 변환
      final categoryStr = category?.toApiString();

      // DataSource 호출
      final response = await _dataSource.fetchCompanions(
        page: page,
        size: size,
        category: categoryStr,
        search: search,
      );

      // DTO → Entity 변환
      return CompanionMapper.toEntityList(response.companions);
    } catch (e) {
      // 에러를 그대로 던짐 (Provider에서 처리)
      rethrow;
    }
  }

  @override
  Future<CompanionEntity> getCompanionById(int id) async {
    try {
      final dto = await _dataSource.fetchCompanionById(id);
      return CompanionMapper.toEntity(dto);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<int> createCompanion(
    CompanionEntity companion, {
    required CompanionCategory category,
  }) async {
    try {
      final data = {
        'hostUserId': int.tryParse(companion.userId) ?? 0,
        'category': category.toApiString(),
        'title': companion.title,
        'content': companion.content,
        'maxParticipants': companion.maxParticipants,
        'tagNames': companion.tagNames,
        'status': 'OPEN',
      };

      // DataSource 호출 - 생성된 동행 ID 반환
      return await _dataSource.postCompanion(data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> deleteCompanion(int id) async {
    try {
      await _dataSource.deleteCompanion(id);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> updateCompanion(
    int id,
    CompanionEntity companion, {
    required CompanionCategory category,
  }) async {
    try {
      final data = {
        'category': category.toApiString(),
        'title': companion.title,
        'content': companion.content,
        'maxParticipants': companion.maxParticipants,
        'tags': companion.tagNames
            .map((name) => {'tagName': name})
            .toList(),
      };

      await _dataSource.updateCompanion(id, data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<({List<CompanionEntity> companions, String requestId})> getRecommendations({
    required String sessionId,
    int size = 3,
  }) async {
    try {
      final response = await _dataSource.fetchRecommendations(
        sessionId: sessionId,
        size: size,
      );

      return (
        companions: CompanionMapper.toEntityList(response.companions),
        requestId: response.requestId,
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> recordRecommendationClick({
    required String requestId,
    required String sessionId,
    required int companionId,
  }) async {
    try {
      await _dataSource.postRecommendationClick(
        requestId: requestId,
        sessionId: sessionId,
        companionId: companionId,
      );
    } catch (e) {
      rethrow;
    }
  }
}