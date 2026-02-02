import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../domain/entity/dutchpay_detail_entity.dart';
import '../../dutchpay_list/dutchpay_list_provider.dart';
import 'amount_input_state.dart';
import '../member/member_select_state.dart';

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

  /// 더치페이 생성
  Future<int?> createDutchpay({
    required int companionId,
    required String title,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final payments = state.amounts.entries
          .map((e) => DutchpaySplitEntity(userId: e.key, amount: e.value))
          .toList();

      final result = await ref.read(dutchpayRepositoryProvider).createDutchpay(
            companionId: companionId,
            title: title,
            expiresAt: DateTime.now()
                .add(const Duration(days: 7))
                .toUtc()
                .toIso8601String(),
            payments: payments,
          );

      state = state.copyWith(isLoading: false);
      return result.dutchpayId;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return null;
    }
  }
}
