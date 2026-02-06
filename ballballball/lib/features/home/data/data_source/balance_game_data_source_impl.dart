import 'package:dio/dio.dart';
import '../dto/balance_game_dto.dart';
import 'balance_game_data_source.dart';

/// 밸런스 게임 DataSource 실제 API 구현
class BalanceGameDataSourceImpl implements BalanceGameDataSource {
  final Dio _dio;

  BalanceGameDataSourceImpl(this._dio);

  @override
  Future<BalanceGameListResponseDto> fetchActiveGames() async {
    final response = await _dio.get('/api/v1/balance-games/active');

    // API 응답 구조:
    // {
    //   "success": true,
    //   "code": "SUCCESS",
    //   "message": null,
    //   "data": {
    //     "games": [...]
    //   }
    // }

    final data = response.data['data'] as Map<String, dynamic>;
    return BalanceGameListResponseDto.fromJson(data);
  }

  @override
  Future<BalanceGameListResponseDto> fetchAllGames() async {
    // 백엔드 전체 목록 API 준비 전까지 /active 사용
    final response = await _dio.get('/api/v1/balance-games/active');

    final data = response.data['data'] as Map<String, dynamic>;
    return BalanceGameListResponseDto.fromJson(data);
  }

  @override
  Future<BalanceVoteResponseDto> vote({
    required int postId,
    required String choice,
  }) async {
    final response = await _dio.post(
      '/api/v1/balance-games/$postId/vote',
      data: {'choice': choice},
    );

    final data = response.data['data'] as Map<String, dynamic>;
    return BalanceVoteResponseDto.fromJson(data);
  }
}
