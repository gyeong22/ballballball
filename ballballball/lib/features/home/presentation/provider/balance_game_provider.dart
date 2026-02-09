import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../community/data/dto/comment/response/community_comment_list_dto.dart';
import '../../data/data_source/balance_game_data_source_provider.dart';
import '../../data/dto/balance_game_dto.dart';
import '../../data/mapper/balance_game_mapper.dart';
import '../../domain/entity/balance_game_entity.dart';
import 'balance_game_state.dart';

part 'balance_game_provider.g.dart';

/// 홈 화면 밸런스 게임 Notifier
@riverpod
class BalanceGameNotifier extends _$BalanceGameNotifier {
  /// 투표 실패로 만료 확인된 게임 ID (백엔드에서 expiredAt 안 내려줄 때 대비)
  final Set<int> _failedGameIds = {};

  @override
  BalanceGameState build() {
    loadGame();
    return const BalanceGameState.initial();
  }

  /// 밸런스 게임 로드
  Future<void> loadGame() async {
    state = const BalanceGameState.loading();

    try {
      final dataSource = ref.read(balanceGameDataSourceProvider);
      final response = await dataSource.fetchActiveGames();
      final allGames = BalanceGameMapper.toEntityList(response.games);
      // 홈화면에는 만료되지 않은 게임 + 투표 실패한 게임 제외
      final games = allGames
          .where((g) => !g.isExpired && !_failedGameIds.contains(g.postId))
          .toList();

      if (games.isEmpty) {
        state = const BalanceGameState.empty();
      } else {
        // 첫 번째 게임만 사용
        final game = games.first;
        state = BalanceGameState.loaded(
          game: game,
          selectedChoice: game.myChoice,
        );
      }
    } catch (e) {
      state = BalanceGameState.error(message: e.toString());
    }
  }

  /// 선택지 선택 (로컬 상태만 변경)
  void selectChoice(String choice) {
    state.maybeWhen(
      loaded: (game, _) {
        state = BalanceGameState.loaded(
          game: game,
          selectedChoice: choice,
        );
      },
      orElse: () {},
    );
  }

  /// 투표 제출. 성공 시 true, 실패 시 false 반환.
  /// 만료된 게임으로 실패하면 자동으로 다음 게임으로 전환.
  Future<bool> submitVote() async {
    return await state.maybeWhen(
      loaded: (game, selectedChoice) async {
        if (selectedChoice == null) return false;
        if (game.hasVoted) return false;
        if (game.isExpired) return false;

        try {
          final dataSource = ref.read(balanceGameDataSourceProvider);
          final voteResponse = await dataSource.vote(
            postId: game.postId,
            choice: selectedChoice,
          );

          final updatedGame = BalanceGameMapper.applyVoteResponse(
            game,
            voteResponse,
          );

          state = BalanceGameState.loaded(
            game: updatedGame,
            selectedChoice: selectedChoice,
          );

          return true;
        } catch (e) {
          // 투표 실패 → 만료된 게임일 가능성 높음
          // 해당 게임을 제외하고 다음 게임 로드
          _failedGameIds.add(game.postId);
          await loadGame();
          return false;
        }
      },
      orElse: () async => false,
    );
  }

  /// 새로고침
  Future<void> refresh() async {
    await loadGame();
  }
}

/// 밸런스 게임 목록 Notifier (전체보기용)
@riverpod
class BalanceGameListNotifier extends _$BalanceGameListNotifier {
  @override
  BalanceGameListState build() {
    loadGames();
    return const BalanceGameListState.initial();
  }

  /// 밸런스 게임 목록 로드
  Future<void> loadGames() async {
    state = const BalanceGameListState.loading();

    try {
      final dataSource = ref.read(balanceGameDataSourceProvider);
      final response = await dataSource.fetchAllGames();
      final games = BalanceGameMapper.toEntityList(response.games);

      if (games.isEmpty) {
        state = const BalanceGameListState.empty();
      } else {
        state = BalanceGameListState.loaded(games: games);
      }
    } catch (e) {
      state = BalanceGameListState.error(message: e.toString());
    }
  }

  /// 새로고침
  Future<void> refresh() async {
    await loadGames();
  }
}

/// 밸런스 게임 상세 화면 Notifier
@riverpod
class BalanceGameDetailNotifier extends _$BalanceGameDetailNotifier {
  @override
  BalanceGameDetailState build(int postId) {
    loadDetail(postId);
    return const BalanceGameDetailState.initial();
  }

  /// 상세 정보 로드
  Future<void> loadDetail(int postId) async {
    state = const BalanceGameDetailState.loading();

    try {
      final dataSource = ref.read(balanceGameDataSourceProvider);

      // 게임 정보 + 댓글 동시 로드
      final responses = await Future.wait([
        dataSource.fetchAllGames(),
        dataSource.fetchComments(postId: postId),
      ]);

      final gameResponse = responses[0] as BalanceGameListResponseDto;
      final games = BalanceGameMapper.toEntityList(gameResponse.games);
      final game = games.firstWhere(
        (g) => g.postId == postId,
        orElse: () => throw Exception('게임을 찾을 수 없습니다.'),
      );

      final commentResponse = responses[1] as CommunityCommentListDto;
      final comments = BalanceGameMapper.toCommentEntityList(commentResponse.items);

      state = BalanceGameDetailState.loaded(
        game: game,
        comments: comments,
      );
    } catch (e) {
      state = BalanceGameDetailState.error(message: e.toString());
    }
  }

  /// 댓글 작성
  Future<bool> createComment(String content) async {
    return await state.maybeWhen(
      loaded: (game, comments, _) async {
        state = BalanceGameDetailState.loaded(
          game: game,
          comments: comments,
          isSubmittingComment: true,
        );

        try {
          final dataSource = ref.read(balanceGameDataSourceProvider);
          final dto = await dataSource.createComment(
            postId: postId,
            content: content,
          );

          final newComment = BalanceGameMapper.toCommentEntity(dto);
          state = BalanceGameDetailState.loaded(
            game: game,
            comments: [...comments, newComment],
          );
          return true;
        } catch (e) {
          state = BalanceGameDetailState.loaded(
            game: game,
            comments: comments,
          );
          return false;
        }
      },
      orElse: () async => false,
    );
  }

  /// 댓글 삭제
  Future<bool> deleteComment(int commentId) async {
    return await state.maybeWhen(
      loaded: (game, comments, _) async {
        try {
          final dataSource = ref.read(balanceGameDataSourceProvider);
          await dataSource.deleteComment(commentId: commentId);

          final updated = comments.where((c) => c.id != commentId).toList();
          state = BalanceGameDetailState.loaded(
            game: game,
            comments: updated,
          );
          return true;
        } catch (e) {
          return false;
        }
      },
      orElse: () async => false,
    );
  }

  /// 댓글 좋아요 토글
  Future<void> toggleCommentLike(int commentId) async {
    state.maybeWhen(
      loaded: (game, comments, _) async {
        try {
          final dataSource = ref.read(balanceGameDataSourceProvider);
          final result = await dataSource.toggleCommentLike(
            commentId: commentId,
          );

          final updated = comments.map((c) {
            if (c.id == commentId) {
              return c.copyWith(
                isLiked: result.liked,
                likeCount: result.likeCount,
              );
            }
            return c;
          }).toList();

          state = BalanceGameDetailState.loaded(
            game: game,
            comments: updated,
          );
        } catch (_) {}
      },
      orElse: () {},
    );
  }

  /// 새로고침
  Future<void> refresh() async {
    await loadDetail(postId);
  }
}
