import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../core/auth/auth_provider.dart';
import '../../../../../core/providers/dio_provider.dart';
import '../../../../chat/data/dto/chat_room_dto.dart';
import 'companion_evaluation_state.dart';

part 'companion_evaluation_provider.g.dart';

/// 동행 평가 Notifier (companionId를 파라미터로 받아 해당 동행의 참가자를 가져옴)
@riverpod
class CompanionEvaluationNotifier extends _$CompanionEvaluationNotifier {
  @override
  CompanionEvaluationState build(int companionId) {
    _loadMembers();
    return const CompanionEvaluationState(allMembers: []);
  }

  /// companionId로 채팅방 멤버 조회
  Future<void> _loadMembers() async {
    try {
      final dio = ref.read(dioProvider);
      final authNotifier = ref.read(authNotifierProvider.notifier);
      final currentUserId = authNotifier.currentUserId;

      debugPrint('🔍 [평가] companionId: $companionId로 멤버 조회 시작');

      // 1. companionId로 채팅방 조회 (roomId 획득)
      final chatRoomResponse = await dio.post(
        '/api/v1/chat/rooms/companion',
        data: {'companionId': companionId},
      );

      // roomId 추출
      final data = chatRoomResponse.data['data'];
      final int roomId;
      if (data is int) {
        roomId = data;
      } else if (data is Map<String, dynamic>) {
        roomId = data['roomId'] as int;
      } else {
        throw Exception('roomId를 찾을 수 없습니다');
      }

      debugPrint('✅ [평가] 채팅방 roomId: $roomId');

      // 2. roomId로 멤버 목록 조회
      final membersResponse = await dio.get('/api/v1/chat/rooms/$roomId/members');
      final membersData = membersResponse.data['data'] as Map<String, dynamic>;
      final memberDtos = (membersData['items'] as List<dynamic>)
          .map((json) => ChatRoomMemberItemDto.fromJson(json as Map<String, dynamic>))
          .toList();

      debugPrint('🔍 [평가] 전체 멤버 수: ${memberDtos.length}, 현재 userId: $currentUserId');

      // 3. 현재 사용자 제외하고 EvaluationMember로 변환
      final members = memberDtos
          .where((m) => m.userId != currentUserId)
          .map((m) => EvaluationMember(
                userId: m.userId,
                nickname: m.nickname ?? '알 수 없음',
                profileImageUrl: m.profileImageUrl,
              ))
          .toList();

      debugPrint('✅ [평가] 평가 대상 멤버 수: ${members.length}');
      for (final member in members) {
        debugPrint('  - ${member.nickname} (userId: ${member.userId})');
      }

      state = state.copyWith(allMembers: members);
    } catch (e, stackTrace) {
      debugPrint('❌ [평가] 멤버 로드 실패: $e');
      debugPrint('Stack trace: $stackTrace');
      // 멤버 로드 실패 시 빈 목록
      state = state.copyWith(allMembers: []);
    }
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
