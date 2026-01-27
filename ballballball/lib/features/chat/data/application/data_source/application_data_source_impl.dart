import 'package:dio/dio.dart';

import '../dto/application_detail_dto.dart';
import '../dto/application_list_dto.dart';
import 'application_data_source.dart';

/// 가입요청 Data Source 구현체
class ApplicationDataSourceImpl implements ApplicationDataSource {
  final Dio _dio;

  ApplicationDataSourceImpl(this._dio);

  @override
  Future<ApplicationListResponseDto> getApplicationList(int companionId) async {
    final response = await _dio.get('/api/companions/$companionId/applications');
    return ApplicationListResponseDto.fromJson(response.data);
  }

  @override
  Future<ApplicationDetailResponseDto> getApplicationDetail(
      int applicationId) async {
    final response = await _dio.get('/api/applications/$applicationId');
    return ApplicationDetailResponseDto.fromJson(response.data);
  }

  @override
  Future<void> approveApplication(int applicationId) async {
    await _dio.post('/api/applications/$applicationId/approve');
  }

  @override
  Future<void> rejectApplication(int applicationId) async {
    await _dio.post('/api/applications/$applicationId/reject');
  }
}
