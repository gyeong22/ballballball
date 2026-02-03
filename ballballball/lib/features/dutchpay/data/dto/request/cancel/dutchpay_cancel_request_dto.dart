import 'package:freezed_annotation/freezed_annotation.dart';

part 'dutchpay_cancel_request_dto.freezed.dart';
part 'dutchpay_cancel_request_dto.g.dart';

@freezed
class DutchpayCancelRequestDto with _$DutchpayCancelRequestDto {
  const factory DutchpayCancelRequestDto({
    required String cancelReason,
  }) = _DutchpayCancelRequestDto;

  factory DutchpayCancelRequestDto.fromJson(Map<String, dynamic> json) =>
      _$DutchpayCancelRequestDtoFromJson(json);
}
