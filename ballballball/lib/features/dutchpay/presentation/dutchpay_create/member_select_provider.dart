import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'member_select_state.dart';

part 'member_select_provider.g.dart';

/// 인원선택 Notifier
@riverpod
class MemberSelectNotifier extends _$MemberSelectNotifier {
  @override
  MemberSelectState build() {
    // 목 데이터: 동행방 참가자 목록 (나중에 API로 교체)
    return const MemberSelectState(
      members: [
        DutchpayMember(userId: 3, nickname: '야구러버'),
        DutchpayMember(userId: 7, nickname: '집중력박살'),
        DutchpayMember(userId: 9, nickname: '만다린'),
      ],
    );
  }

  void removeMember(int userId) {
    state = state.copyWith(
      members: state.members.where((m) => m.userId != userId).toList(),
    );
  }
}
