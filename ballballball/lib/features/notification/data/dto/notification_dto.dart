import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_dto.freezed.dart';
part 'notification_dto.g.dart';

/// 알림 DTO (API 응답 구조)
@freezed
class NotificationDto with _$NotificationDto {
  const factory NotificationDto({
    required int notificationId,
    int? senderId,
    required String type,
    int? referenceId,
    required String message,
    // Java boolean isRead -> Jackson serializes as "read"
    @JsonKey(name: 'read') required bool isRead,
    required DateTime createdAt,
  }) = _NotificationDto;

  factory NotificationDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationDtoFromJson(json);
}

/// 알림 목록 응답 DTO
@freezed
class NotificationListResponseDto with _$NotificationListResponseDto {
  const factory NotificationListResponseDto({
    required List<NotificationDto> notifications,
    int? nextCursor,
    required bool hasNext,
  }) = _NotificationListResponseDto;

  factory NotificationListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationListResponseDtoFromJson(json);
}
