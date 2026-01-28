import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/profile_setup/baseball_level_entity.dart';
import '../../domain/profile_setup/team_entity.dart';

part 'profile_setup_state.freezed.dart';

@freezed
class ProfileSetupState with _$ProfileSetupState {
  const factory ProfileSetupState({
    @Default(false) bool isLoading,
    @Default('') String nickname,
    TeamEntity? favoriteTeam,
    BaseballLevelEntity? baseballLevel,
    @Default(false) bool isNicknameChecked,
    String? errorMessage,
  }) = _ProfileSetupState;
}
