import 'package:freezed_annotation/freezed_annotation.dart';

part 'dutchpay_notification_request_dto.freezed.dart';
part 'dutchpay_notification_request_dto.g.dart';

@freezed
class DutchpayNotificationRequestDto with _$DutchpayNotificationRequestDto {
  const factory DutchpayNotificationRequestDto({
    String? message,
  }) = _DutchpayNotificationRequestDto;

  factory DutchpayNotificationRequestDto.fromJson(Map<String, dynamic> json) =>
      _$DutchpayNotificationRequestDtoFromJson(json);
}
