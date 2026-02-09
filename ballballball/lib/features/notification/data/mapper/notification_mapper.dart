import '../../domain/notification_entity.dart';
import '../../domain/notification_type.dart';
import '../dto/notification_dto.dart';

/// DTO와 Entity 간 변환을 담당하는 Mapper
class NotificationMapper {
  NotificationMapper._();

  /// DTO → Entity 변환
  static NotificationEntity toEntity(NotificationDto dto) {
    return NotificationEntity(
      id: dto.notificationId,
      senderId: dto.senderId,
      type: NotificationType.fromString(dto.type),
      referenceId: dto.referenceId,
      message: dto.message,
      isRead: dto.isRead,
      createdAt: dto.createdAt,
    );
  }

  /// DTO 리스트 → Entity 리스트 변환
  static List<NotificationEntity> toEntityList(List<NotificationDto> dtos) {
    return dtos.map(toEntity).toList();
  }
}
