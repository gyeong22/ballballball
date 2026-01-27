import '../../domain/entity/chat_room_entity.dart';
import '../../domain/entity/chat_message_entity.dart';

/// 채팅 Data Source 인터페이스
abstract interface class ChatDataSource {
  /// 동행 ID로 채팅방 조회
  Future<ChatRoomEntity> getChatRoomByCompanionId(int companionId);

  /// 메시지 목록 조회
  Future<List<ChatMessageEntity>> getMessages({
    required int roomId,
    int page = 0,
    int size = 50,
  });

  /// 메시지 전송
  Future<ChatMessageEntity> sendMessage({
    required int roomId,
    required String content,
  });
}
