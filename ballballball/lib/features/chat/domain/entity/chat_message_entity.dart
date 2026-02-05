/// 메시지 타입
enum ChatMessageType {
  text,
  image,
}

/// 채팅 메시지 엔티티
class ChatMessageEntity {
  final int id;
  final String senderId;
  final String senderName;
  final String senderProfileImg;
  final String content;
  final ChatMessageType type;
  final DateTime createdAt;
  final bool isMe;

  ChatMessageEntity({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.senderProfileImg,
    required this.content,
    this.type = ChatMessageType.text,
    required this.createdAt,
    required this.isMe,
  });

  /// 이미지 메시지 여부
  bool get isImage => type == ChatMessageType.image;

  /// 시간 표시 (오전/오후 HH:mm)
  String get timeDisplay {
    final hour = createdAt.hour;
    final minute = createdAt.minute.toString().padLeft(2, '0');
    final period = hour < 12 ? '오전' : '오후';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$period $displayHour:$minute';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ChatMessageEntity && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
