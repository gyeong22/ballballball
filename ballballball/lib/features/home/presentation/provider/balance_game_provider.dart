import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/data_source/balance_game_data_source_provider.dart';
import '../../data/mapper/balance_game_mapper.dart';
import '../../domain/entity/balance_game_entity.dart';
import 'balance_game_state.dart';

part 'balance_game_provider.g.dart';

/// 홈 화면 밸런스 게임 Notifier
@riverpod
class BalanceGameNotifier extends _$BalanceGameNotifier {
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
      final games = BalanceGameMapper.toEntityList(response.games);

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

  /// 투표 제출
  Future<bool> submitVote() async {
    return await state.maybeWhen(
      loaded: (game, selectedChoice) async {
        if (selectedChoice == null) return false;
        if (game.hasVoted) return false;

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
      final response = await dataSource.fetchActiveGames();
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
      final response = await dataSource.fetchActiveGames();
      final games = BalanceGameMapper.toEntityList(response.games);

      final game = games.firstWhere(
        (g) => g.postId == postId,
        orElse: () => throw Exception('게임을 찾을 수 없습니다.'),
      );

      // 목 댓글 데이터
      final mockComments = _getMockComments();

      state = BalanceGameDetailState.loaded(
        game: game,
        comments: mockComments,
      );
    } catch (e) {
      state = BalanceGameDetailState.error(message: e.toString());
    }
  }

  /// 목 댓글 데이터
  List<BalanceGameCommentEntity> _getMockComments() {
    return [
      BalanceGameCommentEntity(
        id: 1,
        nickname: '야구팬123',
        content: '당연히 A죠! 이건 진리입니다.',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        choice: 'A',
      ),
      BalanceGameCommentEntity(
        id: 2,
        nickname: '직관러',
        content: 'B가 맞는 것 같아요. 저는 항상 이쪽이에요.',
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
        choice: 'B',
      ),
      BalanceGameCommentEntity(
        id: 3,
        nickname: '뉴비야구',
        content: '둘 다 좋은데 고르기 어렵네요 ㅋㅋ',
        createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
        choice: 'A',
      ),
    ];
  }

  /// 새로고침
  Future<void> refresh() async {
    await loadDetail(postId);
  }
}
