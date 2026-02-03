import 'package:freezed_annotation/freezed_annotation.dart';

part 'dutchpay_prepare_response_dto.freezed.dart';
part 'dutchpay_prepare_response_dto.g.dart';

@freezed
class DutchpayPrepareResponseDto with _$DutchpayPrepareResponseDto {
  const factory DutchpayPrepareResponseDto({
    required String orderId,
    required int amount,
  }) = _DutchpayPrepareResponseDto;

  factory DutchpayPrepareResponseDto.fromJson(Map<String, dynamic> json) =>
      _$DutchpayPrepareResponseDtoFromJson(json);
}
