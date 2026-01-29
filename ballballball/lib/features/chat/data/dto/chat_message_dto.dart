import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_message_dto.freezed.dart';
part 'chat_message_dto.g.dart';

/// 채팅 메시지 목록 조회 응답 DTO
@freezed
class ChatMessageListResponseDto with _$ChatMessageListResponseDto {
  const factory ChatMessageListResponseDto({
    required ChatMessageListDataDto data,
  }) = _ChatMessageListResponseDto;

  factory ChatMessageListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageListResponseDtoFromJson(json);
}

@freezed
class ChatMessageListDataDto with _$ChatMessageListDataDto {
  const factory ChatMessageListDataDto({
    @Default([]) List<ChatMessageItemDto> messages,
    int? nextCursor,
    @Default(false) bool hasNext,
  }) = _ChatMessageListDataDto;

  factory ChatMessageListDataDto.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageListDataDtoFromJson(json);
}

/// 채팅 메시지 아이템 DTO
@freezed
class ChatMessageItemDto with _$ChatMessageItemDto {
  const factory ChatMessageItemDto({
    required int messageId,
    required int senderId,
    required String content,
    required String type,
    required String createdAt,
    // 추가 사용자 정보 (멤버 목록에서 조합)
    String? senderNickname,
    String? senderProfileImage,
  }) = _ChatMessageItemDto;

  factory ChatMessageItemDto.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageItemDtoFromJson(json);
}

/// WebSocket 브로드캐스트 메시지 DTO
@freezed
class ChatMessageBroadcastDto with _$ChatMessageBroadcastDto {
  const factory ChatMessageBroadcastDto({
    required int messageId,
    required int roomId,
    required int userId,
    required String type,
    required String content,
    required String createdAt,
  }) = _ChatMessageBroadcastDto;

  factory ChatMessageBroadcastDto.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageBroadcastDtoFromJson(json);
}

/// 메시지 전송 요청 DTO (REST API용)
@freezed
class ChatSendRequestDto with _$ChatSendRequestDto {
  const factory ChatSendRequestDto({
    required String content,
    required int senderId,
  }) = _ChatSendRequestDto;

  factory ChatSendRequestDto.fromJson(Map<String, dynamic> json) =>
      _$ChatSendRequestDtoFromJson(json);
}
