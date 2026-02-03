import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entity/dutchpay_summary_entity.dart';

part 'dutchpay_list_state.freezed.dart';

@freezed
class DutchpayListState with _$DutchpayListState {
  const factory DutchpayListState({
    @Default(false) bool isLoading,
    @Default(false) bool isInitialized,
    @Default([]) List<DutchpaySummaryEntity> dutchpays,
    String? errorMessage,
  }) = _DutchpayListState;
}
