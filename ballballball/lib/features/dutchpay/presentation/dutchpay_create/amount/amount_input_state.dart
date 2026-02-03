import 'package:freezed_annotation/freezed_annotation.dart';

import '../member/member_select_state.dart';

part 'amount_input_state.freezed.dart';

@freezed
class AmountInputState with _$AmountInputState {
  const AmountInputState._();

  const factory AmountInputState({
    @Default([]) List<DutchpayMember> members,
    @Default({}) Map<int, int> amounts,
    @Default(false) bool isLoading,
    String? errorMessage,
  }) = _AmountInputState;

  /// 전체 금액 합계
  int get totalAmount => amounts.values.fold(0, (sum, v) => sum + v);

  /// 모든 멤버에 금액이 입력되었는지
  bool get isAllFilled =>
      members.isNotEmpty &&
      members.every((m) => (amounts[m.userId] ?? 0) > 0);
}
