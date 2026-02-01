import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entity/dutchpay_detail_entity.dart';

part 'dutchpay_detail_state.freezed.dart';

@freezed
class DutchpayDetailState with _$DutchpayDetailState {
  const DutchpayDetailState._();

  const factory DutchpayDetailState({
    @Default(false) bool isLoading,
    DutchpayDetailEntity? detail,
    @Default(0) int selectedTabIndex,
    String? errorMessage,
  }) = _DutchpayDetailState;

  /// 현재 탭에 표시할 결제 목록
  List<DutchpayPaymentEntity> get currentPayments {
    if (detail == null) return [];
    return selectedTabIndex == 0
        ? detail!.unsettledPayments
        : detail!.settledPayments;
  }

  /// 미정산 인원 수
  int get unsettledCount => detail?.unsettledPayments.length ?? 0;

  /// 정산완료 인원 수
  int get settledCount => detail?.settledPayments.length ?? 0;
}
