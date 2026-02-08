import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../chat/presentation/provider/chat_room_provider.dart';
import 'member_select_state.dart';

part 'member_select_provider.g.dart';

/// 인원선택 Notifier (companionId와 roomId를 파라미터로 받아 해당 채팅방의 참가자를 가져옴)
@riverpod
class MemberSelectNotifier extends _$MemberSelectNotifier {
  @override
  MemberSelectState build(int companionId, int roomId) {
    // 채팅방 provider에서 참가자 목록 가져오기
    final chatRoomState = ref.watch(chatRoomNotifierProvider(roomId));

    final members = chatRoomState.maybeWhen(
      loaded: (room, messages, isSending) {
        return room.participants.map((p) {
          return DutchpayMember(
            userId: int.tryParse(p.id) ?? 0,
            nickname: p.nickname,
            profileImageUrl: p.profileImg.isNotEmpty ? p.profileImg : null,
          );
        }).toList();
      },
      orElse: () => <DutchpayMember>[],
    );

    // 초기에는 모든 멤버 선택
    final selectedIds = members.map((m) => m.userId).toList();

    return MemberSelectState(
      allMembers: members,
      selectedUserIds: selectedIds,
    );
  }

  void toggleMember(int userId) {
    final isSelected = state.selectedUserIds.contains(userId);
    if (isSelected) {
      state = state.copyWith(
        selectedUserIds: state.selectedUserIds.where((id) => id != userId).toList(),
      );
    } else {
      state = state.copyWith(
        selectedUserIds: [...state.selectedUserIds, userId],
      );
    }
  }
}
