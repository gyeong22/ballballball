import '../../../community/data/dto/comment/response/community_comment_dto.dart';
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

  /// CommunityCommentDto를 BalanceGameCommentEntity로 변환
  static BalanceGameCommentEntity toCommentEntity(CommunityCommentDto dto) {
    return BalanceGameCommentEntity(
      id: dto.commentId,
      postId: dto.postId,
      userId: dto.author.userId,
      nickname: dto.author.nickname,
      content: dto.content,
      profileImageKey: dto.author.profileImageKey,
      createdAt: dto.createdAt.isNotEmpty
          ? DateTime.parse(dto.createdAt).toLocal()
          : DateTime.now(),
      likeCount: dto.likeCount,
      isLiked: dto.isLiked,
      edited: dto.edited,
    );
  }

  /// CommunityCommentDto 리스트를 BalanceGameCommentEntity 리스트로 변환
  static List<BalanceGameCommentEntity> toCommentEntityList(
    List<CommunityCommentDto> dtos,
  ) {
    return dtos.map(toCommentEntity).toList();
  }
}
