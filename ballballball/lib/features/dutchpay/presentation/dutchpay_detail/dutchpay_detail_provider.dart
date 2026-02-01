import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/dto/request/create/dutchpay_create_request_dto.dart';
import '../../domain/entity/dutchpay_detail_entity.dart';
import '../dutchpay_list/dutchpay_list_provider.dart';
import 'dutchpay_detail_state.dart';

part 'dutchpay_detail_provider.g.dart';

@riverpod
class DutchpayDetailNotifier extends _$DutchpayDetailNotifier {
  @override
  DutchpayDetailState build() {
    return const DutchpayDetailState();
  }

  /// 금액입력 화면에서 넘어올 때: mock createDutchpay 호출 + 모든 멤버를 미정산으로 설정
  Future<void> initFromAmountInput({
    required List<({int userId, String nickname, String? profileImageUrl, int amount})> members,
  }) async {
    final totalAmount = members.fold<int>(0, (sum, m) => sum + m.amount);
    final now = DateTime.now();

    // mock DataSource에 항목 추가
    final dataSource = ref.read(dutchpayDataSourceProvider);
    final createResult = await dataSource.createDutchpay(
      companionId: 0,
      request: DutchpayCreateRequestDto(
        title: '더치페이',
        payments: members
            .map((m) => DutchpayPaymentRequestDto(
                  userId: m.userId,
                  amount: m.amount,
                ))
            .toList(),
      ),
    );

    final detail = DutchpayDetailEntity(
      dutchpayId: createResult.dutchpayId,
      companionId: 0,
      createdBy: 0,
      title: '더치페이',
      totalAmount: totalAmount,
      status: 'PROCEEDING',
      createdAt: now.toIso8601String(),
      progress: DutchpayProgressEntity(
        paidCount: 0,
        totalCount: members.length,
        paidAmount: 0,
      ),
      splits: members
          .map((m) => DutchpaySplitEntity(userId: m.userId, amount: m.amount))
          .toList(),
      payments: members
          .map((m) => DutchpayPaymentEntity(userId: m.userId, status: 'READY'))
          .toList(),
      me: const DutchpayMeEntity(userId: 9, amount: 0, status: 'READY'),
    );
    state = state.copyWith(detail: detail);
  }

  /// 목록에서 상세 조회할 때 (목 데이터, 추후 API 교체)
  void loadMockDetail(int dutchpayId) {
    final detail = DutchpayDetailEntity(
      dutchpayId: dutchpayId,
      companionId: 1,
      createdBy: 1,
      title: '치킨 더치페이',
      totalAmount: 58000,
      status: 'PROCEEDING',
      expiresAt: '2026-02-01T14:00:00+09:00',
      createdAt: '2026-01-27T14:33:00+09:00',
      progress: const DutchpayProgressEntity(
        paidCount: 2,
        totalCount: 3,
        paidAmount: 48000,
      ),
      splits: const [
        DutchpaySplitEntity(userId: 3, amount: 20000),
        DutchpaySplitEntity(userId: 7, amount: 28000),
        DutchpaySplitEntity(userId: 9, amount: 10000),
      ],
      payments: const [
        DutchpayPaymentEntity(userId: 3, status: 'DONE', paidAt: '2026-01-31T13:03:00+09:00'),
        DutchpayPaymentEntity(userId: 7, status: 'DONE', paidAt: '2026-01-31T14:20:00+09:00'),
        DutchpayPaymentEntity(userId: 9, status: 'READY'),
      ],
      me: const DutchpayMeEntity(userId: 9, amount: 10000, status: 'READY'),
    );
    state = state.copyWith(detail: detail);
  }

  /// 탭 변경
  void changeTab(int index) {
    state = state.copyWith(selectedTabIndex: index);
  }
}
