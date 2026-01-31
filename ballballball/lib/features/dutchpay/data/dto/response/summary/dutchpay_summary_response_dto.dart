import 'package:freezed_annotation/freezed_annotation.dart';

part 'dutchpay_summary_response_dto.freezed.dart';
part 'dutchpay_summary_response_dto.g.dart';

@freezed
class DutchpaySummaryResponseDto with _$DutchpaySummaryResponseDto {
  const factory DutchpaySummaryResponseDto({
    required int dutchpayId,
    required String title,
    required int totalAmount,
    required String status,
    String? expiresAt,
    required String createdAt,
    required int myAmount,
    required String myPaymentStatus,
    required int paidCount,
    required int totalCount,
  }) = _DutchpaySummaryResponseDto;

  factory DutchpaySummaryResponseDto.fromJson(Map<String, dynamic> json) =>
      _$DutchpaySummaryResponseDtoFromJson(json);
}
