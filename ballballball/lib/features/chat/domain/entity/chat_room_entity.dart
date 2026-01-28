import 'chat_message_entity.dart';

/// 채팅방 엔티티
class ChatRoomEntity {
  final int id;
  final int companionId;
  final String companionTitle;
  final List<ChatParticipant> participants;
  final List<ChatMessageEntity> messages;
  final DateTime? lastMessageAt;

  ChatRoomEntity({
    required this.id,
    required this.companionId,
    required this.companionTitle,
    required this.participants,
    required this.messages,
    this.lastMessageAt,
  });

  /// 참여자 수
  int get participantCount => participants.length;

  /// 마지막 메시지
  ChatMessageEntity? get lastMessage =>
      messages.isNotEmpty ? messages.last : null;
}

/// 채팅방 참여자
class ChatParticipant {
  final String id;
  final String nickname;
  final String profileImg;
  final bool isHost;

  ChatParticipant({
    required this.id,
    required this.nickname,
    required this.profileImg,
    required this.isHost,
  });
}
