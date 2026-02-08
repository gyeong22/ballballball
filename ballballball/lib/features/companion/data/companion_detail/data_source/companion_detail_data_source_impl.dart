import 'package:dio/dio.dart';
import '../dto/companion_detail_dto.dart';
import 'companion_detail_data_source.dart';

class CompanionDetailDataSourceImpl implements CompanionDetailDataSource {
  final Dio _dio;

  CompanionDetailDataSourceImpl(this._dio);

  @override
  Future<CompanionDetailDto> fetchCompanionDetail(int companionId) async {
    final response = await _dio.get('/api/v1/companions/$companionId');
    print('!!!!!!!!!! COMPANION DETAIL API RESPONSE !!!!!!!!!!');
    print(response.data['data']['companion']);
    print('!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!');
    return CompanionDetailDto.fromJson(response.data['data']['companion']);
  }

  @override
  Future<void> postJoinRequest(int companionId, String message) async {
    await _dio.post(
      '/api/v1/companions/$companionId/applications',
      data: {
        'message': message,
        'appliedSource': null,
        'appliedRequestId': null,
      },
    );
  }

  @override
  Future<void> deleteCancelJoin(int companionId) async {
    await _dio.patch(
      '/api/v1/companions/$companionId/leave',
      data: {
        'message': '',
        'appliedSource': '',
        'appliedRequestId': '',
      },
    );
  }

  @override
  Future<void> endCompanion(int companionId) async {
    await _dio.patch('/api/v1/companions/$companionId/end');
  }
}