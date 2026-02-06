// lib/features/companion/presentation/companion_detail/companion_detail_provider.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../../temporary_user/current_user_provider.dart';
import '../../../data/companion_detail/repository/companion_detail_repository_provider.dart';
import '../state/companion_detail_state.dart';


part 'companion_detail_provider.g.dart';

@riverpod
class CompanionDetailNotifier extends _$CompanionDetailNotifier {
  @override
  CompanionDetailState build(int companionId) {
    Future.microtask(_loadCompanionDetail);
    return const CompanionDetailState.loading();
  }

  Future<void> _loadCompanionDetail() async {
    state = const CompanionDetailState.loading();

    try {
      final repository = ref.read(companionDetailRepositoryProvider);
      final companion = await repository.getCompanionDetail(this.companionId);

      final currentUser = ref.read(currentUserProvider);
      final currentUserId = currentUser?.id ?? '';

      state = CompanionDetailState.loaded(
        companion: companion,
        isHost: companion.isHost(currentUserId),
        isParticipating: companion.isParticipate,  // Entity에서 가져옴
      );
    } catch (e) {
      state = CompanionDetailState.error(
        message: e.toString(),
      );
    }
  }

  Future<bool> joinCompanion(String message) async {
    if (message.trim().isEmpty) return false;

    return state.maybeWhen(
      loaded: (
          companion,
          isHost,
          isParticipating,
          isJoining,
          isCanceling,
          ) async {
        // 이미 신청 중이면 중복 요청 방지
        if (isJoining) return false;

        state = CompanionDetailState.loaded(
          companion: companion,
          isHost: isHost,
          isParticipating: isParticipating,
          isJoining: true,
          isCanceling: isCanceling,
        );

        try {
          final repository = ref.read(companionDetailRepositoryProvider);
          await repository.joinCompanion(this.companionId, message);

          await _loadCompanionDetail();
          return true;
        } catch (e) {
          state = CompanionDetailState.loaded(
            companion: companion,
            isHost: isHost,
            isParticipating: isParticipating,
            isJoining: false,
            isCanceling: isCanceling,
          );
          return false;
        }
      },
      orElse: () async => false,
    );
  }

  Future<bool> cancelJoin() async {
    return state.maybeWhen(
      loaded: (
          companion,
          isHost,
          isParticipating,
          isJoining,
          isCanceling,
          ) async {
        state = CompanionDetailState.loaded(
          companion: companion,
          isHost: isHost,
          isParticipating: isParticipating,
          isJoining: isJoining,
          isCanceling: true,
        );

        try {
          final repository = ref.read(companionDetailRepositoryProvider);
          await repository.cancelJoin(this.companionId);

          await _loadCompanionDetail();
          return true;
        } catch (e) {
          state = CompanionDetailState.loaded(
            companion: companion,
            isHost: isHost,
            isParticipating: isParticipating,
            isJoining: isJoining,
            isCanceling: false,
          );
          return false;
        }
      },
      orElse: () async => false,
    );
  }

  Future<void> retry() async {
    await _loadCompanionDetail();
  }
}