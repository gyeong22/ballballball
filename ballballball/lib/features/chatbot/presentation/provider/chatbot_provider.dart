import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/auth/auth_provider.dart';
import '../../../../core/websocket/websocket_provider.dart';
import '../../data/data_source/chatbot_data_source.dart';
import '../state/chatbot_state.dart';

part 'chatbot_provider.g.dart';

/// 챗봇 Notifier (모드별로 분리)
@riverpod
class ChatbotNotifier extends _$ChatbotNotifier {
  int? _roomId;
  late ChatbotMode _mode;

  @override
  ChatbotState build(ChatbotMode mode) {
    _mode = mode;

    ref.onDispose(() {
      _disconnectWebSocket();
    });

    _loadChatbotRoom();
    return const ChatbotState.initial();
  }

  /// 현재 모드
  ChatbotMode get currentMode => _mode;

  /// 챗봇 채팅방 로드
  Future<void> _loadChatbotRoom() async {
    state = const ChatbotState.loading();

    try {
      final dataSource = ref.read(chatbotDataSourceProvider);
      _roomId = await dataSource.getChatbotRoomId(botName: _mode.botName);

      // 기존 메시지 로드
      final messages = await _loadMessages();

      // 대화 내역이 없으면 챗봇이 먼저 인사
      if (messages.isEmpty) {
        messages.add(ChatbotMessage(
          id: 0,
          content: _mode.emptyMessage,
          isMe: false,
          type: ChatbotMessageType.chatbot,
          createdAt: DateTime.now(),
        ));
      }

      state = ChatbotState.loaded(
        roomId: _roomId!,
        messages: messages,
      );

      // WebSocket 연결
      await _connectWebSocket();
    } catch (e) {
      state = ChatbotState.error(message: e.toString());
    }
  }

  /// 기존 메시지 로드
  Future<List<ChatbotMessage>> _loadMessages() async {
    if (_roomId == null) return [];

    try {
      final dataSource = ref.read(chatbotDataSourceProvider);
      final authNotifier = ref.read(authNotifierProvider.notifier);
      final currentUserId = authNotifier.currentUserId;

      print('🔍 [Chatbot] Loading messages for room: $_roomId, currentUserId: $currentUserId');

      final messageDtos = await dataSource.getMessages(roomId: _roomId!);
      print('🔍 [Chatbot] Loaded ${messageDtos.length} messages from API');

      final messages = messageDtos.map((dto) {
        final isMe = dto.senderId == currentUserId;
        final type = dto.type == 'CHATBOT'
            ? ChatbotMessageType.chatbot
            : ChatbotMessageType.text;

        return ChatbotMessage(
          id: dto.messageId,
          content: dto.content,
          isMe: isMe,
          type: type,
          createdAt: dto.createdAt,
        );
      }).toList();

      // 시간순 정렬 (오래된 것 먼저)
      messages.sort((a, b) => a.createdAt.compareTo(b.createdAt));
      return messages;
    } catch (e) {
      // 메시지 로드 실패해도 빈 리스트로 진행
      return [];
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
    if (_roomId != null) {
      final wsManager = ref.read(webSocketManagerProvider.notifier);
      wsManager.unsubscribeFromRoom(_roomId!);
    }
  }

  /// WebSocket 메시지 수신 처리
  void _onWebSocketMessage(Map<String, dynamic> json) {
    final authNotifier = ref.read(authNotifierProvider.notifier);
    final currentUserId = authNotifier.currentUserId;

    final messageId = json['messageId'] as int? ?? DateTime.now().millisecondsSinceEpoch;
    final userId = json['userId'] as int?;
    final content = json['content'] as String? ?? '';
    final typeStr = json['type'] as String? ?? 'TEXT';
    final createdAtStr = json['createdAt'] as String?;

    final isMe = userId != null && userId == currentUserId;
    final type = typeStr == 'CHATBOT' ? ChatbotMessageType.chatbot : ChatbotMessageType.text;

    DateTime createdAt;
    try {
      createdAt = createdAtStr != null ? DateTime.parse(createdAtStr) : DateTime.now();
    } catch (_) {
      createdAt = DateTime.now();
    }

    final message = ChatbotMessage(
      id: messageId,
      content: content,
      isMe: isMe,
      type: type,
      createdAt: createdAt,
    );

    // 내가 보낸 메시지가 아닌 경우에만 추가 (낙관적 업데이트로 이미 추가됨)
    if (!isMe) {
      _addMessage(message);
    }
  }

  /// 메시지 전송
  Future<bool> sendMessage(String content) async {
    if (content.trim().isEmpty) return false;

    final loadedData = _getLoadedData();
    if (loadedData == null) return false;

    final (roomId, messages, isSending) = loadedData;

    if (isSending) return false;

    final authNotifier = ref.read(authNotifierProvider.notifier);
    final currentUserId = authNotifier.currentUserId;

    if (currentUserId == null || _roomId == null) return false;

    state = ChatbotState.loaded(
      roomId: roomId,
      messages: messages,
      isSending: true,
    );

    try {
      // 낙관적 업데이트: 내 메시지 먼저 추가
      final tempMessage = ChatbotMessage(
        id: DateTime.now().millisecondsSinceEpoch,
        content: content.trim(),
        isMe: true,
        type: ChatbotMessageType.text,
        createdAt: DateTime.now(),
      );

      state = ChatbotState.loaded(
        roomId: roomId,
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
      state = ChatbotState.loaded(
        roomId: roomId,
        messages: messages,
        isSending: false,
      );
      return false;
    }
  }

  /// 새로고침
  Future<void> refresh() async {
    _disconnectWebSocket();
    await _loadChatbotRoom();
  }

  /// 메시지 추가
  void _addMessage(ChatbotMessage message) {
    final loadedData = _getLoadedData();
    if (loadedData == null) return;

    final (roomId, messages, _) = loadedData;

    // 중복 메시지 체크
    if (messages.any((m) => m.id == message.id)) return;

    state = ChatbotState.loaded(
      roomId: roomId,
      messages: [...messages, message],
    );
  }

  /// loaded 상태의 데이터 추출
  (int, List<ChatbotMessage>, bool)? _getLoadedData() {
    return state.maybeWhen(
      loaded: (roomId, messages, isSending) => (roomId, messages, isSending),
      orElse: () => null,
    );
  }
}
