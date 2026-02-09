import 'package:freezed_annotation/freezed_annotation.dart';

part 'dutchpay_create_response_dto.freezed.dart';
part 'dutchpay_create_response_dto.g.dart';

@freezed
class DutchpayCreateResponseDto with _$DutchpayCreateResponseDto {
  const factory DutchpayCreateResponseDto({
    required int dutchpayId,
    required String status,
    required int totalAmount,
    String? expiresAt,
    required String createdAt,
  }) = _DutchpayCreateResponseDto;

  factory DutchpayCreateResponseDto.fromJson(Map<String, dynamic> json) =>
      _$DutchpayCreateResponseDtoFromJson(json);
}
