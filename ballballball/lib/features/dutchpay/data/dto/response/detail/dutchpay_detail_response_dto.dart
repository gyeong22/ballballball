import 'package:freezed_annotation/freezed_annotation.dart';

part 'dutchpay_detail_response_dto.freezed.dart';
part 'dutchpay_detail_response_dto.g.dart';

@freezed
class DutchpayDetailResponseDto with _$DutchpayDetailResponseDto {
  const factory DutchpayDetailResponseDto({
    required int dutchpayId,
    required int companionId,
    required int createdBy,
    required String title,
    required int totalAmount,
    required String status,
    String? expiresAt,
    required String createdAt,
    required DutchpayProgressDto progress,
    required List<DutchpaySplitDto> splits,
    required List<DutchpayPaymentDto> payments,
    required DutchpayMeDto me,
  }) = _DutchpayDetailResponseDto;

  factory DutchpayDetailResponseDto.fromJson(Map<String, dynamic> json) =>
      _$DutchpayDetailResponseDtoFromJson(json);
}

@freezed
class DutchpayProgressDto with _$DutchpayProgressDto {
  const factory DutchpayProgressDto({
    required int paidCount,
    required int totalCount,
    required int paidAmount,
  }) = _DutchpayProgressDto;

  factory DutchpayProgressDto.fromJson(Map<String, dynamic> json) =>
      _$DutchpayProgressDtoFromJson(json);
}

@freezed
class DutchpaySplitDto with _$DutchpaySplitDto {
  const factory DutchpaySplitDto({
    required int userId,
    required int amount,
  }) = _DutchpaySplitDto;

  factory DutchpaySplitDto.fromJson(Map<String, dynamic> json) =>
      _$DutchpaySplitDtoFromJson(json);
}

@freezed
class DutchpayPaymentDto with _$DutchpayPaymentDto {
  const factory DutchpayPaymentDto({
    required int userId,
    required String status,
    @JsonKey(name: 'approvedAt') String? paidAt,
  }) = _DutchpayPaymentDto;

  factory DutchpayPaymentDto.fromJson(Map<String, dynamic> json) =>
      _$DutchpayPaymentDtoFromJson(json);
}

@freezed
class DutchpayMeDto with _$DutchpayMeDto {
  const factory DutchpayMeDto({
    required int userId,
    required int amount,
    required String status,
  }) = _DutchpayMeDto;

  factory DutchpayMeDto.fromJson(Map<String, dynamic> json) =>
      _$DutchpayMeDtoFromJson(json);
}
