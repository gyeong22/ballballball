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
}
