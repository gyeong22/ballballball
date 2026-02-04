import '../dto/balance_game_dto.dart';

/// 밸런스 게임 DataSource 인터페이스
abstract class BalanceGameDataSource {
  /// 활성 밸런스 게임 목록 조회
  Future<BalanceGameListResponseDto> fetchActiveGames();

  /// 투표
  Future<BalanceVoteResponseDto> vote({
    required int postId,
    required String choice,
  });
}
