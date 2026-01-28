import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repository/chat_repository_provider.dart';
import '../../domain/entity/chat_message_entity.dart';
import '../../domain/entity/chat_room_entity.dart';
import '../state/chat_room_state.dart';

part 'chat_room_provider.g.dart';

/// 채팅방 Notifier
@riverpod
class ChatRoomNotifier extends _$ChatRoomNotifier {
  @override
  ChatRoomState build(int companionId) {
    _loadChatRoom();
    return const ChatRoomState.initial();
  }

  /// 채팅방 로드
  Future<void> _loadChatRoom() async {
    state = const ChatRoomState.loading();

    try {
      final repository = ref.read(chatRepositoryProvider);
      final room = await repository.getChatRoomByCompanionId(companionId);

      state = ChatRoomState.loaded(
        room: room,
        messages: room.messages,
      );
    } catch (e) {
      state = ChatRoomState.error(message: e.toString());
    }
  }

  /// 메시지 전송
  Future<bool> sendMessage(String content) async {
    // 빈 메시지 무시
    if (content.trim().isEmpty) return false;

    // loaded 상태에서만 전송 가능
    final loadedData = _getLoadedData();
    if (loadedData == null) return false;

    final (room, messages, isSending) = loadedData;

    // 이미 전송 중이면 무시
    if (isSending) return false;

    state = ChatRoomState.loaded(
      room: room,
      messages: messages,
      isSending: true,
    );

    try {
      final repository = ref.read(chatRepositoryProvider);
      final newMessage = await repository.sendMessage(
        roomId: room.id,
        content: content.trim(),
      );

      state = ChatRoomState.loaded(
        room: room,
        messages: [...messages, newMessage],
        isSending: false,
      );

      return true;
    } catch (e) {
      state = ChatRoomState.loaded(
        room: room,
        messages: messages,
        isSending: false,
      );
      return false;
    }
  }

  /// 새로고침
  Future<void> refresh() async {
    await _loadChatRoom();
  }

  /// 메시지 추가 (실시간용)
  void addMessage(ChatMessageEntity message) {
    final loadedData = _getLoadedData();
    if (loadedData == null) return;

    final (room, messages, _) = loadedData;

    state = ChatRoomState.loaded(
      room: room,
      messages: [...messages, message],
    );
  }

  /// loaded 상태의 데이터 추출
  (ChatRoomEntity, List<ChatMessageEntity>, bool)? _getLoadedData() {
    return state.maybeWhen(
      loaded: (room, messages, isSending) => (room, messages, isSending),
      orElse: () => null,
    );
  }
}
