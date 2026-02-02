import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../chat/presentation/provider/chat_room_provider.dart';
import 'member_select_state.dart';

part 'member_select_provider.g.dart';

/// 인원선택 Notifier (companionId를 파라미터로 받아 해당 동행의 참가자를 가져옴)
@riverpod
class MemberSelectNotifier extends _$MemberSelectNotifier {
  @override
  MemberSelectState build(int companionId) {
    // 채팅방 provider에서 참가자 목록 가져오기
    final chatRoomState = ref.watch(chatRoomNotifierProvider(companionId));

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

    return MemberSelectState(members: members);
  }

  void removeMember(int userId) {
    state = state.copyWith(
      members: state.members.where((m) => m.userId != userId).toList(),
    );
  }
}
