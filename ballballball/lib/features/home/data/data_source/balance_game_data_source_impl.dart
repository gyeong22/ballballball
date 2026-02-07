import 'package:dio/dio.dart';
import '../../../community/data/dto/comment/response/community_comment_dto.dart';
import '../../../community/data/dto/comment/response/community_comment_list_dto.dart';
import '../dto/balance_game_dto.dart';
import 'balance_game_data_source.dart';

/// 밸런스 게임 DataSource 실제 API 구현
class BalanceGameDataSourceImpl implements BalanceGameDataSource {
  final Dio _dio;

  BalanceGameDataSourceImpl(this._dio);

  @override
  Future<BalanceGameListResponseDto> fetchActiveGames() async {
    // /active는 Redis 캐시에서 expiredAt=null로 내려오므로
    // 전체 목록 API를 사용하여 expiredAt 확보
    final response = await _dio.get('/api/v1/balance-games');

    final data = response.data['data'] as Map<String, dynamic>;
    return BalanceGameListResponseDto.fromJson(data);
  }

  @override
  Future<BalanceGameListResponseDto> fetchAllGames() async {
    final response = await _dio.get('/api/v1/balance-games');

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

  @override
  Future<CommunityCommentListDto> fetchComments({
    required int postId,
    int? cursor,
    int size = 50,
  }) async {
    final queryParams = <String, dynamic>{'size': size};
    if (cursor != null) queryParams['cursor'] = cursor;

    final response = await _dio.get(
      '/api/v1/balance-games/$postId/comments',
      queryParameters: queryParams,
    );

    final data = response.data['data'] as Map<String, dynamic>;
    return CommunityCommentListDto.fromJson(data);
  }

  @override
  Future<CommunityCommentDto> createComment({
    required int postId,
    required String content,
  }) async {
    final response = await _dio.post(
      '/api/v1/balance-games/$postId/comments',
      data: {'content': content},
    );

    final data = response.data['data'] as Map<String, dynamic>;
    return CommunityCommentDto.fromJson(data);
  }

  @override
  Future<void> deleteComment({required int commentId}) async {
    await _dio.delete('/api/v1/balance-games/comments/$commentId');
  }

  @override
  Future<({int commentId, bool liked, int likeCount})> toggleCommentLike({
    required int commentId,
  }) async {
    final response = await _dio.post(
      '/api/v1/balance-games/comments/$commentId/likes',
    );

    final data = response.data['data'] as Map<String, dynamic>;
    return (
      commentId: data['commentId'] as int,
      liked: data['liked'] as bool,
      likeCount: (data['likeCount'] as num).toInt(),
    );
  }
}
