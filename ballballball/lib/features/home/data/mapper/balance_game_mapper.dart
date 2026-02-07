import '../../domain/entity/balance_game_entity.dart';
import '../dto/balance_game_dto.dart';

/// 밸런스 게임 DTO를 Entity로 변환하는 매퍼
class BalanceGameMapper {
  /// BalanceGameDto를 BalanceGameEntity로 변환
  static BalanceGameEntity toEntity(BalanceGameDto dto) {
    return BalanceGameEntity(
      postId: dto.postId,
      question: dto.question,
      optionA: dto.optionA,
      optionB: dto.optionB,
      countA: dto.countA,
      countB: dto.countB,
      myChoice: dto.myChoice,
      expiredAt: dto.expiredAt != null ? DateTime.parse(dto.expiredAt!).toLocal() : null,
    );
  }

  /// BalanceGameDto 리스트를 BalanceGameEntity 리스트로 변환
  static List<BalanceGameEntity> toEntityList(List<BalanceGameDto> dtos) {
    return dtos.map(toEntity).toList();
  }

  /// 투표 응답을 기존 Entity에 반영
  static BalanceGameEntity applyVoteResponse(
    BalanceGameEntity entity,
    BalanceVoteResponseDto voteResponse,
  ) {
    return entity.copyWith(
      countA: voteResponse.countA,
      countB: voteResponse.countB,
      myChoice: voteResponse.choice,
    );
  }
}
