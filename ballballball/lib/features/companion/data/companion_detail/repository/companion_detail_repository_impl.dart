

import '../../../domain/detail/entity/companion_detail_entity.dart';
import '../../../domain/detail/repository/companion_detail_repository.dart';
import '../data_source/companion_detail_data_source.dart';
import '../mapper/companion_detail_mapper.dart';

class CompanionDetailRepositoryImpl implements CompanionDetailRepository {
  final CompanionDetailDataSource _dataSource;

  CompanionDetailRepositoryImpl(this._dataSource);

  @override
  Future<CompanionDetailEntity> getCompanionDetail(int companionId) async {
    try {
      final dto = await _dataSource.fetchCompanionDetail(companionId);
      return CompanionDetailMapper.toEntity(dto);
    } catch (e) {
      throw Exception('동행 상세 정보를 불러오는데 실패했습니다: $e');
    }
  }

  @override
  Future<void> joinCompanion(int companionId, String message) async {
    try {
      await _dataSource.postJoinRequest(companionId, message);
    } catch (e) {
      throw Exception('참가 신청에 실패했습니다: $e');
    }
  }

  @override
  Future<void> cancelJoin(int companionId) async {
    try {
      await _dataSource.deleteCancelJoin(companionId);
    } catch (e) {
      throw Exception('참가 취소에 실패했습니다: $e');
    }
  }

  @override
  Future<void> endCompanion(int companionId) async {
    try {
      await _dataSource.endCompanion(companionId);
    } catch (e) {
      throw Exception('동행 종료에 실패했습니다: $e');
    }
  }
}