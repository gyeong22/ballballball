import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'amount_input_state.dart';
import 'member_select_state.dart';

part 'amount_input_provider.g.dart';

@riverpod
class AmountInputNotifier extends _$AmountInputNotifier {
  @override
  AmountInputState build() {
    return const AmountInputState();
  }

  /// 인원선택 화면에서 전달받은 멤버 목록 설정
  void setMembers(List<DutchpayMember> members) {
    state = state.copyWith(members: members, amounts: {});
  }

  /// 특정 멤버 금액 변경
  void updateAmount(int userId, int amount) {
    final newAmounts = Map<int, int>.from(state.amounts);
    newAmounts[userId] = amount;
    state = state.copyWith(amounts: newAmounts);
  }
}
