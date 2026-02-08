import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../core/auth/auth_provider.dart';
import '../../../../../core/providers/dio_provider.dart';
import '../../../../chat/presentation/provider/chat_room_provider.dart';
import 'companion_evaluation_state.dart';

part 'companion_evaluation_provider.g.dart';

/// 동행 평가 Notifier (companionId를 파라미터로 받아 해당 동행의 참가자를 가져옴)
@riverpod
class CompanionEvaluationNotifier extends _$CompanionEvaluationNotifier {
  @override
  CompanionEvaluationState build(int companionId) {
    // 채팅방 provider에서 참가자 목록 가져오기
    final chatRoomState = ref.watch(chatRoomNotifierProvider(companionId));

    // 현재 사용자 ID
    final authNotifier = ref.read(authNotifierProvider.notifier);
    final currentUserId = authNotifier.currentUserId;

    final members = chatRoomState.maybeWhen(
      loaded: (room, messages, isSending) {
        return room.participants
            .where((p) {
              final userId = int.tryParse(p.id) ?? 0;
              return userId != currentUserId;
            })
            .map((p) {
              return EvaluationMember(
                userId: int.tryParse(p.id) ?? 0,
                nickname: p.nickname,
                profileImageUrl: p.profileImg.isNotEmpty ? p.profileImg : null,
              );
            })
            .toList();
      },
      orElse: () => <EvaluationMember>[],
    );

    return CompanionEvaluationState(allMembers: members);
  }

  /// 개별 멤버 평가 저장
  void rateMember(int userId, int rating) {
    state = state.copyWith(
      ratings: {...state.ratings, userId: rating},
    );
  }

  /// 전체 평가 제출
  /// POST /api/v1/companions/{companionId}/reviews
  /// body: { "revieweeId": int, "rating": int }
  Future<bool> submitEvaluations() async {
    if (!state.isAllRated) return false;

    state = state.copyWith(isSubmitting: true);

    try {
      final dio = ref.read(dioProvider);

      for (final entry in state.ratings.entries) {
        await dio.post(
          '/api/v1/companions/$companionId/reviews',
          data: {
            'revieweeId': entry.key,
            'rating': entry.value,
          },
        );
      }

      state = state.copyWith(isSubmitting: false);
      return true;
    } catch (e) {
      state = state.copyWith(isSubmitting: false);
      return false;
    }
  }
}
