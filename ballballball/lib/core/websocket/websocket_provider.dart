import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../auth/auth_provider.dart';
import '../providers/dio_provider.dart';
import 'websocket_service.dart';

part 'websocket_provider.g.dart';

/// WebSocket 서비스 인스턴스 (deprecated - WebSocketManager 사용 권장)
@Riverpod(keepAlive: true)
WebSocketService webSocketService(WebSocketServiceRef ref) {
  final dio = ref.read(dioProvider);

  final service = WebSocketService(
    baseUrl: dio.options.baseUrl,
    getAccessToken: () => '',
  );

  ref.onDispose(() {
    service.dispose();
  });

  return service;
}

/// WebSocket 서비스를 토큰과 함께 초기화하는 Provider
@Riverpod(keepAlive: true)
class WebSocketManager extends _$WebSocketManager {
  WebSocketService? _service;

  @override
  WebSocketService? build() {
    return null;
  }

  /// WebSocket 연결 초기화
  Future<void> initialize() async {
    if (_service != null && _service!.currentState == WebSocketConnectionState.connected) {
      return;
    }

    final dio = ref.read(dioProvider);
    final authStorage = ref.read(authStorageProvider);
    final tokens = await authStorage.readTokens();

    if (tokens.accessToken == null || tokens.accessToken!.isEmpty) {
      return;
    }

    final accessToken = tokens.accessToken!;

    _service = WebSocketService(
      baseUrl: dio.options.baseUrl,
      getAccessToken: () => accessToken,
    );

    await _service!.connect();
    state = _service;
  }

  /// WebSocket 연결 해제
  void disconnect() {
    _service?.disconnect();
    _service = null;
    state = null;
  }

  /// 채팅방 구독
  void subscribeToRoom(int roomId, void Function(Map<String, dynamic>) onMessage) {
    _service?.subscribeToRoom(roomId, onMessage);
  }

  /// 채팅방 구독 해제
  void unsubscribeFromRoom(int roomId) {
    _service?.unsubscribeFromRoom(roomId);
  }

  /// 메시지 전송
  void sendMessage({
    required int roomId,
    required String content,
    required int senderId,
  }) {
    _service?.sendMessage(
      roomId: roomId,
      content: content,
      senderId: senderId,
    );
  }

  /// 이미지 메시지 전송
  void sendImageMessage({
    required int roomId,
    required String imageKey,
    required int senderId,
  }) {
    _service?.sendImageMessage(
      roomId: roomId,
      imageKey: imageKey,
      senderId: senderId,
    );
  }

  /// 현재 연결 상태
  WebSocketConnectionState get connectionState =>
      _service?.currentState ?? WebSocketConnectionState.disconnected;
}
