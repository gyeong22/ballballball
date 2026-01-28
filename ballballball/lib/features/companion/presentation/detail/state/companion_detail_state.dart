import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/detail/entity/companion_detail_entity.dart';


part 'companion_detail_state.freezed.dart';

@freezed
class CompanionDetailState with _$CompanionDetailState {
  const factory CompanionDetailState.loading() = _Loading;

  const factory CompanionDetailState.loaded({
    required CompanionDetailEntity companion,
    required bool isHost,
    required bool isParticipating,
    @Default(false) bool isJoining,
    @Default(false) bool isCanceling,
  }) = _Loaded;

  const factory CompanionDetailState.error({
    required String message,
  }) = _Error;
}