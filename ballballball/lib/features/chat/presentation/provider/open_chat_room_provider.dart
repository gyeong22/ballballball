import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/auth/auth_provider.dart';
import '../../../../core/websocket/websocket_provider.dart';
import '../../data/data_source/chat_data_source_provider.dart';
import '../../data/dto/chat_room_dto.dart';
import '../../data/mapper/chat_mapper.dart';
import '../../domain/entity/chat_message_entity.dart';

part 'open_chat_room_provider.g.dart';

/// 오픈 채팅방 상태
sealed class OpenChatRoomState {
  const OpenChatRoomState();
}

class OpenChatRoomInitial extends OpenChatRoomState {
  const OpenChatRoomInitial();
}

class OpenChatRoomLoading extends OpenChatRoomState {
  const OpenChatRoomLoading();
}

class OpenChatRoomLoaded extends OpenChatRoomState {
  final List<ChatMessageEntity> messages;
  final bool isSending;

  const OpenChatRoomLoaded({
    required this.messages,
    this.isSending = false,
  });

  OpenChatRoomLoaded copyWith({
    List<ChatMessageEntity>? messages,
    bool? isSending,
  }) {
    return OpenChatRoomLoaded(
      messages: messages ?? this.messages,
      isSending: isSending ?? this.isSending,
    );
  }
}

class OpenChatRoomError extends OpenChatRoomState {
  final String message;

  const OpenChatRoomError({required this.message});
}

extension OpenChatRoomStateX on OpenChatRoomState {
  T when<T>({
    required T Function() initial,
    required T Function() loading,
    required T Function(List<ChatMessageEntity> messages, bool isSending) loaded,
    required T Function(String message) error,
  }) {
    return switch (this) {
      OpenChatRoomInitial() => initial(),
      OpenChatRoomLoading() => loading(),
      OpenChatRoomLoaded(:final messages, :final isSending) =>
        loaded(messages, isSending),
      OpenChatRoomError(:final message) => error(message),
    };
  }
}

/// 오픈 채팅방 Notifier
@riverpod
class OpenChatRoomNotifier extends _$OpenChatRoomNotifier {
  Map<int, ChatRoomMemberItemDto>? _memberMap;

  @override
  OpenChatRoomState build(int roomId) {
    ref.onDispose(() {
      _disconnectWebSocket();
    });

    _loadChatRoom();
    return const OpenChatRoomInitial();
  }

  Future<void> _loadChatRoom() async {
    state = const OpenChatRoomLoading();

    try {
      final dataSource = ref.read(chatDataSourceProvider);
      final authNotifier = ref.read(authNotifierProvider.notifier);
      ChatMapper.currentUserId = authNotifier.currentUserId;

      // 멤버 정보 로드
      final members = await dataSource.getChatRoomMembers(roomId);
      _memberMap = ChatMapper.createMemberMap(members);

      // 메시지 로드
      final messages = await dataSource.getMessages(roomId: roomId);

      state = OpenChatRoomLoaded(messages: messages);

      // WebSocket 연결
      await _connectWebSocket();

      // 읽음 처리
      _markAsRead();
    } catch (e) {
      state = OpenChatRoomError(message: e.toString());
    }
  }

  Future<void> _connectWebSocket() async {
    final wsManager = ref.read(webSocketManagerProvider.notifier);
    await wsManager.initialize();
    wsManager.subscribeToRoom(roomId, _onWebSocketMessage);
  }

  void _disconnectWebSocket() {
    final wsManager = ref.read(webSocketManagerProvider.notifier);
    wsManager.unsubscribeFromRoom(roomId);
  }

  void _onWebSocketMessage(Map<String, dynamic> json) {
    final authNotifier = ref.read(authNotifierProvider.notifier);
    ChatMapper.currentUserId = authNotifier.currentUserId;

    final message = ChatMapper.mapWebSocketMessageToEntity(
      json,
      memberMap: _memberMap,
    );

    if (!message.isMe) {
      _addMessage(message);
    }
  }

  Future<bool> sendMessage(String content) async {
    if (content.trim().isEmpty) return false;

    final currentState = state;
    if (currentState is! OpenChatRoomLoaded) return false;
    if (currentState.isSending) return false;

    final authNotifier = ref.read(authNotifierProvider.notifier);
    final currentUserId = authNotifier.currentUserId;

    if (currentUserId == null) return false;

    state = currentState.copyWith(isSending: true);

    try {
      // 낙관적 업데이트
      final tempMessage = ChatMessageEntity(
        id: DateTime.now().millisecondsSinceEpoch,
        senderId: currentUserId.toString(),
        senderName: '나',
        senderProfileImg: '',
        content: content.trim(),
        createdAt: DateTime.now(),
        isMe: true,
      );

      state = OpenChatRoomLoaded(
        messages: [...currentState.messages, tempMessage],
        isSending: false,
      );

      // WebSocket으로 전송
      final wsManager = ref.read(webSocketManagerProvider.notifier);
      wsManager.sendMessage(
        roomId: roomId,
        content: content.trim(),
        senderId: currentUserId,
      );

      return true;
    } catch (e) {
      state = currentState.copyWith(isSending: false);
      return false;
    }
  }

  Future<void> refresh() async {
    _disconnectWebSocket();
    await _loadChatRoom();
  }

  void _addMessage(ChatMessageEntity message) {
    final currentState = state;
    if (currentState is! OpenChatRoomLoaded) return;

    if (currentState.messages.any((m) => m.id == message.id)) return;

    state = currentState.copyWith(
      messages: [...currentState.messages, message],
    );
  }

  Future<void> _markAsRead() async {
    try {
      final dataSource = ref.read(chatDataSourceProvider);
      await dataSource.markAsRead(roomId);
    } catch (e) {
      // 읽음 처리 실패는 무시
    }
  }
}
