import 'package:dio/dio.dart';
import '../dto/companion_detail_dto.dart';
import 'companion_detail_data_source.dart';

class CompanionDetailDataSourceImpl implements CompanionDetailDataSource {
  final Dio _dio;

  CompanionDetailDataSourceImpl(this._dio);

  @override
  Future<CompanionDetailDto> fetchCompanionDetail(int companionId) async {
    final response = await _dio.get('/api/companions/$companionId');
    return CompanionDetailDto.fromJson(response.data['data']);
  }

  @override
  Future<void> postJoinRequest(int companionId, String message) async {
    await _dio.post(
      '/api/companions/$companionId/join',
      data: {'message': message},
    );
  }

  @override
  Future<void> deleteCancelJoin(int companionId) async {
    await _dio.delete('/api/companions/$companionId/join');
  }
}