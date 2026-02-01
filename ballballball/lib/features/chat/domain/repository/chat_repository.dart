import '../entity/chat_room_entity.dart';
import '../entity/chat_message_entity.dart';

/// 채팅 Repository 인터페이스
abstract interface class ChatRepository {
  /// 동행 ID로 채팅방 조회 (없으면 생성)
  Future<ChatRoomEntity> getChatRoomByCompanionId(int companionId);

  /// 채팅방 ID로 채팅방 조회
  Future<ChatRoomEntity> getChatRoomById(int roomId);

  /// 채팅방 메시지 목록 조회
  Future<List<ChatMessageEntity>> getMessages({
    required int roomId,
    int? cursor,
    int size = 50,
  });

  /// 메시지 전송
  Future<ChatMessageEntity> sendMessage({
    required int roomId,
    required String content,
  });

  /// 메시지 읽음 처리
  Future<void> markAsRead(int roomId);
}
