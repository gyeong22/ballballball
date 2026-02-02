import 'package:freezed_annotation/freezed_annotation.dart';

part 'dutchpay_create_request_dto.freezed.dart';
part 'dutchpay_create_request_dto.g.dart';

@Freezed(toJson: true)
class DutchpayCreateRequestDto with _$DutchpayCreateRequestDto {
  const factory DutchpayCreateRequestDto({
    required String title,
    String? expiresAt,
    required List<DutchpayPaymentRequestDto> payments,
  }) = _DutchpayCreateRequestDto;

  factory DutchpayCreateRequestDto.fromJson(Map<String, dynamic> json) =>
      _$DutchpayCreateRequestDtoFromJson(json);
}

@freezed
class DutchpayPaymentRequestDto with _$DutchpayPaymentRequestDto {
  const factory DutchpayPaymentRequestDto({
    required int userId,
    required int amount,
  }) = _DutchpayPaymentRequestDto;

  factory DutchpayPaymentRequestDto.fromJson(Map<String, dynamic> json) =>
      _$DutchpayPaymentRequestDtoFromJson(json);
}
