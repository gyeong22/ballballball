import 'package:freezed_annotation/freezed_annotation.dart';

part 'dutchpay_notification_response_dto.freezed.dart';
part 'dutchpay_notification_response_dto.g.dart';

@freezed
class DutchpayNotificationResponseDto with _$DutchpayNotificationResponseDto {
  const factory DutchpayNotificationResponseDto({
    required int chatMessageId,
    required int companionId,
    required String content,
    required String sendAt,
  }) = _DutchpayNotificationResponseDto;

  factory DutchpayNotificationResponseDto.fromJson(Map<String, dynamic> json) =>
      _$DutchpayNotificationResponseDtoFromJson(json);
}
