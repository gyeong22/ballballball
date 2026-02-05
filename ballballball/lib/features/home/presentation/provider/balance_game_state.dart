import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entity/balance_game_entity.dart';

part 'balance_game_state.freezed.dart';

/// 밸런스 게임 상태
@freezed
class BalanceGameState with _$BalanceGameState {
  /// 초기 상태
  const factory BalanceGameState.initial() = BalanceGameStateInitial;

  /// 로딩 중
  const factory BalanceGameState.loading() = BalanceGameStateLoading;

  /// 로드 완료
  const factory BalanceGameState.loaded({
    required BalanceGameEntity game,
    required String? selectedChoice,
  }) = BalanceGameStateLoaded;

  /// 에러
  const factory BalanceGameState.error({
    required String message,
  }) = BalanceGameStateError;

  /// 빈 상태 (활성 게임 없음)
  const factory BalanceGameState.empty() = BalanceGameStateEmpty;
}

/// 밸런스 게임 상세 상태
@freezed
class BalanceGameDetailState with _$BalanceGameDetailState {
  /// 초기 상태
  const factory BalanceGameDetailState.initial() = BalanceGameDetailStateInitial;

  /// 로딩 중
  const factory BalanceGameDetailState.loading() = BalanceGameDetailStateLoading;

  /// 로드 완료
  const factory BalanceGameDetailState.loaded({
    required BalanceGameEntity game,
    required List<BalanceGameCommentEntity> comments,
  }) = BalanceGameDetailStateLoaded;

  /// 에러
  const factory BalanceGameDetailState.error({
    required String message,
  }) = BalanceGameDetailStateError;
}
