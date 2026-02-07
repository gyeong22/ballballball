import '../../../community/data/dto/comment/response/community_comment_dto.dart';
import '../../../community/data/dto/comment/response/community_comment_list_dto.dart';
import '../dto/balance_game_dto.dart';

/// 밸런스 게임 DataSource 인터페이스
abstract class BalanceGameDataSource {
  /// 활성 밸런스 게임 목록 조회
  Future<BalanceGameListResponseDto> fetchActiveGames();

  /// 전체 밸런스 게임 목록 조회 (만료 포함)
  Future<BalanceGameListResponseDto> fetchAllGames();

  /// 투표
  Future<BalanceVoteResponseDto> vote({
    required int postId,
    required String choice,
  });

  /// 댓글 목록 조회
  Future<CommunityCommentListDto> fetchComments({
    required int postId,
    int? cursor,
    int size = 50,
  });

  /// 댓글 작성
  Future<CommunityCommentDto> createComment({
    required int postId,
    required String content,
  });

  /// 댓글 삭제
  Future<void> deleteComment({required int commentId});

  /// 댓글 좋아요 토글
  Future<({int commentId, bool liked, int likeCount})> toggleCommentLike({
    required int commentId,
  });
}
