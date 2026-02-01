import '../../domain/entity/chat_room_entity.dart';
import '../../domain/entity/chat_message_entity.dart';
import '../../domain/repository/chat_repository.dart';
import '../data_source/chat_data_source.dart';

/// 채팅 Repository 구현체
class ChatRepositoryImpl implements ChatRepository {
  final ChatDataSource _dataSource;

  ChatRepositoryImpl(this._dataSource);

  @override
  Future<ChatRoomEntity> getChatRoomByCompanionId(int companionId) {
    return _dataSource.getChatRoomByCompanionId(companionId);
  }

  @override
  Future<ChatRoomEntity> getChatRoomById(int roomId) {
    return _dataSource.getChatRoomById(roomId);
  }

  @override
  Future<List<ChatMessageEntity>> getMessages({
    required int roomId,
    int? cursor,
    int size = 50,
  }) {
    return _dataSource.getMessages(roomId: roomId, cursor: cursor, size: size);
  }

  @override
  Future<ChatMessageEntity> sendMessage({
    required int roomId,
    required String content,
  }) {
    return _dataSource.sendMessage(roomId: roomId, content: content);
  }

  @override
  Future<void> markAsRead(int roomId) {
    return _dataSource.markAsRead(roomId);
  }
}
