import 'package:freezed_annotation/freezed_annotation.dart';

part 'dutchpay_cancel_response_dto.freezed.dart';
part 'dutchpay_cancel_response_dto.g.dart';

@freezed
class DutchpayCancelResponseDto with _$DutchpayCancelResponseDto {
  const factory DutchpayCancelResponseDto({
    required int dutchpayId,
    required String status,
    required DutchpayRefundSummaryDto refundSummary,
  }) = _DutchpayCancelResponseDto;

  factory DutchpayCancelResponseDto.fromJson(Map<String, dynamic> json) =>
      _$DutchpayCancelResponseDtoFromJson(json);
}

@freezed
class DutchpayRefundSummaryDto with _$DutchpayRefundSummaryDto {
  const factory DutchpayRefundSummaryDto({
    @Default(0) int targetCount,
    @Default(0) int canceledCount,
    @Default(0) int failedCount,
  }) = _DutchpayRefundSummaryDto;

  factory DutchpayRefundSummaryDto.fromJson(Map<String, dynamic> json) =>
      _$DutchpayRefundSummaryDtoFromJson(json);
}
