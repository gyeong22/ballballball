import '../../domain/entity/chat_message_entity.dart';
import '../../domain/entity/chat_room_entity.dart';
import '../dto/chat_message_dto.dart';
import '../dto/chat_room_dto.dart';

/// Chat DTO를 Entity로 변환하는 매퍼
class ChatMapper {
  /// 현재 사용자 ID (외부에서 설정)
  static int? currentUserId;

  /// 메시지 타입 문자열 -> Enum 변환
  static ChatMessageType _parseMessageType(String? type) {
    switch (type?.toUpperCase()) {
      case 'IMAGE':
        return ChatMessageType.image;
      case 'TEXT':
      default:
        return ChatMessageType.text;
    }
  }

  /// ChatMessageItemDto -> ChatMessageEntity
  static ChatMessageEntity mapMessageDtoToEntity(
    ChatMessageItemDto dto, {
    Map<int, ChatRoomMemberItemDto>? memberMap,
  }) {
    final member = memberMap?[dto.senderId];

    return ChatMessageEntity(
      id: dto.messageId,
      senderId: dto.senderId.toString(),
      senderName: dto.senderNickname ?? member?.nickname ?? '알 수 없음',
      senderProfileImg: dto.senderProfileImage ?? member?.profileImageUrl ?? '',
      content: dto.content,
      type: _parseMessageType(dto.type),
      createdAt: DateTime.parse(dto.createdAt).toLocal(),
      isMe: currentUserId != null && dto.senderId == currentUserId,
    );
  }

  /// ChatMessageBroadcastDto -> ChatMessageEntity
  static ChatMessageEntity mapBroadcastDtoToEntity(
    ChatMessageBroadcastDto dto, {
    Map<int, ChatRoomMemberItemDto>? memberMap,
  }) {
    final member = memberMap?[dto.userId];

    return ChatMessageEntity(
      id: dto.messageId,
      senderId: dto.userId.toString(),
      senderName: member?.nickname ?? '알 수 없음',
      senderProfileImg: member?.profileImageUrl ?? '',
      content: dto.content,
      type: _parseMessageType(dto.type),
      createdAt: DateTime.parse(dto.createdAt).toLocal(),
      isMe: currentUserId != null && dto.userId == currentUserId,
    );
  }

  /// WebSocket JSON 메시지 -> ChatMessageEntity
  static ChatMessageEntity mapWebSocketMessageToEntity(
    Map<String, dynamic> json, {
    Map<int, ChatRoomMemberItemDto>? memberMap,
  }) {
    final userId = json['userId'] as int? ?? json['senderId'] as int? ?? 0;
    final member = memberMap?[userId];

    return ChatMessageEntity(
      id: json['messageId'] as int? ?? 0,
      senderId: userId.toString(),
      senderName: member?.nickname ?? '알 수 없음',
      senderProfileImg: member?.profileImageUrl ?? '',
      content: json['content'] as String? ?? '',
      type: _parseMessageType(json['type'] as String?),
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String).toLocal()
          : DateTime.now(),
      isMe: currentUserId != null && userId == currentUserId,
    );
  }

  /// ChatRoomMemberItemDto -> ChatParticipant
  static ChatParticipant mapMemberDtoToParticipant(ChatRoomMemberItemDto dto) {
    return ChatParticipant(
      id: dto.userId.toString(),
      nickname: dto.nickname ?? '알 수 없음',
      profileImg: dto.profileImageUrl ?? '',
      isHost: dto.role == 'HOST',
    );
  }

  /// 메시지 목록 변환
  static List<ChatMessageEntity> mapMessageListDtoToEntities(
    List<ChatMessageItemDto> dtos, {
    Map<int, ChatRoomMemberItemDto>? memberMap,
  }) {
    return dtos
        .map((dto) => mapMessageDtoToEntity(dto, memberMap: memberMap))
        .toList();
  }

  /// 멤버 목록 변환
  static List<ChatParticipant> mapMemberListDtoToParticipants(
    List<ChatRoomMemberItemDto> dtos,
  ) {
    return dtos.map(mapMemberDtoToParticipant).toList();
  }

  /// 멤버 맵 생성 (userId -> member)
  static Map<int, ChatRoomMemberItemDto> createMemberMap(
    List<ChatRoomMemberItemDto> members,
  ) {
    return {for (var m in members) m.userId: m};
  }
}
