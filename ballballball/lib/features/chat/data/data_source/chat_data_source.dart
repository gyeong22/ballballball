import '../../domain/entity/chat_room_entity.dart';
import '../../domain/entity/chat_message_entity.dart';
import '../dto/chat_room_dto.dart';

/// 채팅 Data Source 인터페이스
abstract interface class ChatDataSource {
  /// 동행 ID로 채팅방 조회 (없으면 생성)
  Future<ChatRoomEntity> getChatRoomByCompanionId(int companionId);

  /// 채팅방 ID로 채팅방 정보 조회
  Future<ChatRoomEntity> getChatRoomById(int roomId);

  /// 메시지 목록 조회
  Future<List<ChatMessageEntity>> getMessages({
    required int roomId,
    int? cursor,
    int size = 50,
  });

  /// 메시지 전송 (REST API)
  Future<ChatMessageEntity> sendMessage({
    required int roomId,
    required String content,
  });

  /// 채팅방 멤버 목록 조회
  Future<List<ChatRoomMemberItemDto>> getChatRoomMembers(int roomId);

  /// 메시지 읽음 처리
  Future<void> markAsRead(int roomId);

  /// 내 채팅방 목록 조회
  Future<List<ChatRoomListItemDto>> getMyChatRooms({
    int? cursor,
    int size = 20,
  });

  /// 오픈 채팅방 목록 조회
  Future<List<OpenChatRoomDto>> getOpenChatRooms();

  /// 메인 오픈 채팅방 조회
  Future<OpenChatRoomDto> getMainOpenChatRoom();

  /// 오픈 채팅방 참여
  Future<void> joinOpenChatRoom(int roomId);

  /// 오픈 채팅방 생성
  Future<int> createOpenChatRoom({
    required String title,
    String? description,
  });
}
