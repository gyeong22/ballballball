import 'package:freezed_annotation/freezed_annotation.dart';

part 'dutchpay_confirm_request_dto.freezed.dart';
part 'dutchpay_confirm_request_dto.g.dart';

@freezed
class DutchpayConfirmRequestDto with _$DutchpayConfirmRequestDto {
  const factory DutchpayConfirmRequestDto({
    required String paymentKey,
    required String orderId,
    required int amount,
  }) = _DutchpayConfirmRequestDto;

  factory DutchpayConfirmRequestDto.fromJson(Map<String, dynamic> json) =>
      _$DutchpayConfirmRequestDtoFromJson(json);
}
