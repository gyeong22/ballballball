import '../../../domain/entity/application_detail_entity.dart';
import '../../../domain/entity/join_request_entity.dart';
import '../../../domain/repository/application_repository.dart';
import '../data_source/application_data_source.dart';
import '../mapper/application_mapper.dart';

/// 가입요청 Repository 구현체
class ApplicationRepositoryImpl implements ApplicationRepository {
  final ApplicationDataSource _dataSource;

  ApplicationRepositoryImpl(this._dataSource);

  @override
  Future<List<JoinRequestEntity>> getApplicationList(int companionId) async {
    final response = await _dataSource.getApplicationList(companionId);
    return mapApplicationListToEntities(response.data.applications);
  }

  @override
  Future<ApplicationDetailEntity> getApplicationDetail(
      int applicationId) async {
    final response = await _dataSource.getApplicationDetail(applicationId);
    return mapApplicationDetailToEntity(response.data);
  }

  @override
  Future<void> approveApplication(int applicationId) async {
    await _dataSource.approveApplication(applicationId);
  }

  @override
  Future<void> rejectApplication(int applicationId) async {
    await _dataSource.rejectApplication(applicationId);
  }
}
