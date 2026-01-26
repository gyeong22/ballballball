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
  Future<CompanionEntity> createCompanion(CompanionEntity companion) async {
    try {
      // Entity → Map 변환
      final data = {
        'title': companion.title,
        'content': companion.content,
        'maxParticipants': companion.maxParticipants,
        'userId': companion.userId,
        'username': companion.username,
        'profileImg': companion.profileImg,
        'ageGroup': companion.ageGroup,
        'gender': companion.gender,
      };

      // DataSource 호출
      final createdDto = await _dataSource.postCompanion(data);

      // DTO → Entity 변환
      return CompanionMapper.toEntity(createdDto);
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
}