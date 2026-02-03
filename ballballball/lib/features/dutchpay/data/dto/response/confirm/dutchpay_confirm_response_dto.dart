import 'package:freezed_annotation/freezed_annotation.dart';

part 'dutchpay_confirm_response_dto.freezed.dart';
part 'dutchpay_confirm_response_dto.g.dart';

@freezed
class DutchpayConfirmResponseDto with _$DutchpayConfirmResponseDto {
  const factory DutchpayConfirmResponseDto({
    required String paymentStatus,
    required String dutchpayStatus,
    String? approvedAt,
  }) = _DutchpayConfirmResponseDto;

  factory DutchpayConfirmResponseDto.fromJson(Map<String, dynamic> json) =>
      _$DutchpayConfirmResponseDtoFromJson(json);
}
