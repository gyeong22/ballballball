import 'package:freezed_annotation/freezed_annotation.dart';

part 'companion_list_dto.freezed.dart';
part 'companion_list_dto.g.dart';

/// 동행 DTO (API 응답 구조)
@freezed
class CompanionDto with _$CompanionDto {
  const factory CompanionDto({
    required int companionId,
    required String hostUserId,
    required String category,      // "MOVE", "WATCH", "BUY"
    required String title,
    required String content,
    required int maxParticipants,
    required String status,        // "OPEN", "CLOSED"
    String? createdAt,             // ISO 8601 String (nullable)
  }) = _CompanionDto;

  factory CompanionDto.fromJson(Map<String, dynamic> json) =>
      _$CompanionDtoFromJson(json);
}