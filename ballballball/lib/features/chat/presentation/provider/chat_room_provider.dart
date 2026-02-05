import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/auth/auth_provider.dart';
import '../../../../core/websocket/websocket_provider.dart';
import '../../data/dto/chat_room_dto.dart';
import '../../data/mapper/chat_mapper.dart';
import '../../data/data_source/chat_data_source_provider.dart';
import '../../data/repository/chat_repository_provider.dart';
import '../../domain/entity/chat_message_entity.dart';
import '../../domain/entity/chat_room_entity.dart';
import '../state/chat_room_state.dart';

part 'chat_room_provider.g.dart';

/// 채팅방 Notifier
@riverpod
class ChatRoomNotifier extends _$ChatRoomNotifier {
  int? _roomId;
  Map<int, ChatRoomMemberItemDto>? _memberMap;
  StreamSubscription? _connectionSubscription;

  @override
  ChatRoomState build(int companionId) {
    // Notifier가 dispose될 때 정리
    ref.onDispose(() {
      _disconnectWebSocket();
    });

    _loadChatRoom();
    return const ChatRoomState.initial();
  }

  /// 채팅방 로드
  Future<void> _loadChatRoom() async {
    state = const ChatRoomState.loading();

    try {
      final repository = ref.read(chatRepositoryProvider);
      final room = await repository.getChatRoomByCompanionId(companionId);

      _roomId = room.id;

      // 현재 사용자 ID 설정
      final authNotifier = ref.read(authNotifierProvider.notifier);
      ChatMapper.currentUserId = authNotifier.currentUserId;

      // 멤버 정보 로드 (WebSocket 메시지에서 닉네임 표시용)
      final dataSource = ref.read(chatDataSourceProvider);
      final members = await dataSource.getChatRoomMembers(room.id);
      _memberMap = ChatMapper.createMemberMap(members);

      state = ChatRoomState.loaded(
        room: room,
        messages: room.messages,
      );

      // WebSocket 연결
      await _connectWebSocket();

      // 메시지 읽음 처리
      _markAsRead();
    } catch (e) {
      state = ChatRoomState.error(message: e.toString());
    }
  }

  /// WebSocket 연결
  Future<void> _connectWebSocket() async {
    if (_roomId == null) return;

    final wsManager = ref.read(webSocketManagerProvider.notifier);

    // WebSocket 초기화
    await wsManager.initialize();

    // 채팅방 구독
    wsManager.subscribeToRoom(_roomId!, _onWebSocketMessage);
  }

  /// WebSocket 연결 해제
  void _disconnectWebSocket() {
    _connectionSubscription?.cancel();
    _connectionSubscription = null;

    if (_roomId != null) {
      final wsManager = ref.read(webSocketManagerProvider.notifier);
      wsManager.unsubscribeFromRoom(_roomId!);
    }
  }

  /// WebSocket 메시지 수신 처리
  void _onWebSocketMessage(Map<String, dynamic> json) {
    final authNotifier = ref.read(authNotifierProvider.notifier);
    ChatMapper.currentUserId = authNotifier.currentUserId;

    final message = ChatMapper.mapWebSocketMessageToEntity(
      json,
      memberMap: _memberMap,
    );

    // 내가 보낸 메시지가 아닌 경우에만 추가 (이미 로컬에서 추가했으므로)
    if (!message.isMe) {
      addMessage(message);
    }
  }

  /// 메시지 전송 (WebSocket)
  Future<bool> sendMessage(String content) async {
    // 빈 메시지 무시
    if (content.trim().isEmpty) return false;

    // loaded 상태에서만 전송 가능
    final loadedData = _getLoadedData();
    if (loadedData == null) return false;

    final (room, messages, isSending) = loadedData;

    // 이미 전송 중이면 무시
    if (isSending) return false;

    // 현재 사용자 ID
    final authNotifier = ref.read(authNotifierProvider.notifier);
    final currentUserId = authNotifier.currentUserId;

    if (currentUserId == null || _roomId == null) return false;

    state = ChatRoomState.loaded(
      room: room,
      messages: messages,
      isSending: true,
    );

    try {
      // 낙관적 업데이트: 로컬에 메시지 먼저 추가
      final tempMessage = ChatMessageEntity(
        id: DateTime.now().millisecondsSinceEpoch,
        senderId: currentUserId.toString(),
        senderName: '나',
        senderProfileImg: '',
        content: content.trim(),
        createdAt: DateTime.now(),
        isMe: true,
      );

      state = ChatRoomState.loaded(
        room: room,
        messages: [...messages, tempMessage],
        isSending: false,
      );

      // WebSocket으로 메시지 전송
      final wsManager = ref.read(webSocketManagerProvider.notifier);
      wsManager.sendMessage(
        roomId: _roomId!,
        content: content.trim(),
        senderId: currentUserId,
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

  /// 이미지 메시지 전송
  Future<bool> sendImageMessage(String imageUrl) async {
    // 빈 URL 무시
    if (imageUrl.trim().isEmpty) return false;

    // loaded 상태에서만 전송 가능
    final loadedData = _getLoadedData();
    if (loadedData == null) return false;

    final (room, messages, isSending) = loadedData;

    // 이미 전송 중이면 무시
    if (isSending) return false;

    // 현재 사용자 ID
    final authNotifier = ref.read(authNotifierProvider.notifier);
    final currentUserId = authNotifier.currentUserId;

    if (currentUserId == null || _roomId == null) return false;

    state = ChatRoomState.loaded(
      room: room,
      messages: messages,
      isSending: true,
    );

    try {
      // 낙관적 업데이트: 로컬에 이미지 메시지 먼저 추가
      final tempMessage = ChatMessageEntity(
        id: DateTime.now().millisecondsSinceEpoch,
        senderId: currentUserId.toString(),
        senderName: '나',
        senderProfileImg: '',
        content: imageUrl.trim(),
        type: ChatMessageType.image,
        createdAt: DateTime.now(),
        isMe: true,
      );

      state = ChatRoomState.loaded(
        room: room,
        messages: [...messages, tempMessage],
        isSending: false,
      );

      // WebSocket으로 이미지 메시지 전송
      final wsManager = ref.read(webSocketManagerProvider.notifier);
      wsManager.sendImageMessage(
        roomId: _roomId!,
        imageKey: imageUrl.trim(),
        senderId: currentUserId,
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

  /// 메시지 전송 (REST API fallback)
  Future<bool> sendMessageViaRest(String content) async {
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
    _disconnectWebSocket();
    await _loadChatRoom();
  }

  /// 메시지 추가 (실시간용)
  void addMessage(ChatMessageEntity message) {
    final loadedData = _getLoadedData();
    if (loadedData == null) return;

    final (room, messages, _) = loadedData;

    // 중복 메시지 체크
    if (messages.any((m) => m.id == message.id)) return;

    state = ChatRoomState.loaded(
      room: room,
      messages: [...messages, message],
    );
  }

  /// 메시지 읽음 처리
  Future<void> _markAsRead() async {
    if (_roomId == null) return;

    try {
      final repository = ref.read(chatRepositoryProvider);
      await repository.markAsRead(_roomId!);
    } catch (e) {
      // 읽음 처리 실패는 무시
    }
  }

  /// 멤버 맵 설정 (외부에서 주입)
  void setMemberMap(Map<int, ChatRoomMemberItemDto> memberMap) {
    _memberMap = memberMap;
  }

  /// loaded 상태의 데이터 추출
  (ChatRoomEntity, List<ChatMessageEntity>, bool)? _getLoadedData() {
    return state.maybeWhen(
      loaded: (room, messages, isSending) => (room, messages, isSending),
      orElse: () => null,
    );
  }
}
