import 'dart:async';
import 'dart:convert';
import 'package:stomp_dart_client/stomp_dart_client.dart';

/// WebSocket 연결 상태
enum WebSocketConnectionState {
  disconnected,
  connecting,
  connected,
  error,
}

/// WebSocket 서비스 (STOMP 프로토콜)
class WebSocketService {
  static const String _wsEndpoint = '/ws';

  final String baseUrl;
  final String Function() getAccessToken;

  StompClient? _stompClient;
  final Map<String, StompUnsubscribe> _subscriptions = {};

  // 연결 대기 중인 구독 요청을 저장
  final Map<String, void Function(Map<String, dynamic>)> _pendingSubscriptions =
      {};

  final _connectionStateController =
      StreamController<WebSocketConnectionState>.broadcast();
  Stream<WebSocketConnectionState> get connectionState =>
      _connectionStateController.stream;

  WebSocketConnectionState _currentState = WebSocketConnectionState.disconnected;
  WebSocketConnectionState get currentState => _currentState;

  // 재연결 관련
  Timer? _reconnectTimer;
  int _reconnectAttempts = 0;
  static const int _maxReconnectAttempts = 5;
  static const Duration _reconnectDelay = Duration(seconds: 3);

  // 연결 완료 Completer
  Completer<void>? _connectCompleter;

  WebSocketService({
    required this.baseUrl,
    required this.getAccessToken,
  });

  /// WebSocket 연결 (연결 완료까지 대기 가능)
  Future<void> connect() async {
    if (_currentState == WebSocketConnectionState.connected) {
      return;
    }

    if (_currentState == WebSocketConnectionState.connecting) {
      // 이미 연결 중이면 완료를 기다림
      await _connectCompleter?.future;
      return;
    }

    _connectCompleter = Completer<void>();
    _updateState(WebSocketConnectionState.connecting);

    final token = getAccessToken();
    if (token.isEmpty) {
      _updateState(WebSocketConnectionState.error);
      _connectCompleter?.completeError('Token is empty');
      return;
    }

    // HTTP URL을 WebSocket URL로 변환하고 /ws 엔드포인트 추가
    final wsUrl = baseUrl
            .replaceFirst('http://', 'ws://')
            .replaceFirst('https://', 'wss://') +
        _wsEndpoint;

    _stompClient = StompClient(
      config: StompConfig(
        url: wsUrl,
        stompConnectHeaders: {
          'Authorization': 'Bearer $token',
        },
        webSocketConnectHeaders: {
          'Authorization': 'Bearer $token',
        },
        onConnect: _onConnect,
        onDisconnect: _onDisconnect,
        onStompError: _onStompError,
        onWebSocketError: _onWebSocketError,
        reconnectDelay: _reconnectDelay,
      ),
    );

    _stompClient?.activate();

    // 연결 완료까지 대기 (타임아웃 10초)
    try {
      await _connectCompleter!.future.timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          _updateState(WebSocketConnectionState.error);
          throw TimeoutException('WebSocket connection timeout');
        },
      );
    } catch (_) {
      // 연결 실패 시에도 계속 진행 (재연결 로직이 처리)
    }
  }

  /// WebSocket 연결 해제
  void disconnect() {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _reconnectAttempts = 0;
    _pendingSubscriptions.clear();

    // 모든 구독 해제
    for (final unsubscribe in _subscriptions.values) {
      unsubscribe();
    }
    _subscriptions.clear();

    _stompClient?.deactivate();
    _stompClient = null;
    _updateState(WebSocketConnectionState.disconnected);
  }

  /// 채팅방 구독
  void subscribeToRoom(
      int roomId, void Function(Map<String, dynamic>) onMessage) {
    final destination = '/topic/chat/rooms/$roomId';

    if (_subscriptions.containsKey(destination)) {
      return; // 이미 구독 중
    }

    if (_stompClient == null || !_stompClient!.connected) {
      // 연결되면 구독하도록 대기열에 추가
      _pendingSubscriptions[destination] = onMessage;
      return;
    }

    _doSubscribe(destination, onMessage);
  }

  /// 실제 구독 실행
  void _doSubscribe(
      String destination, void Function(Map<String, dynamic>) onMessage) {
    final unsubscribe = _stompClient!.subscribe(
      destination: destination,
      callback: (frame) {
        if (frame.body != null) {
          try {
            final json = jsonDecode(frame.body!) as Map<String, dynamic>;
            onMessage(json);
          } catch (e) {
            // JSON 파싱 에러 무시
          }
        }
      },
    );

    _subscriptions[destination] = unsubscribe;
  }

  /// 채팅방 구독 해제
  void unsubscribeFromRoom(int roomId) {
    final destination = '/topic/chat/rooms/$roomId';

    _pendingSubscriptions.remove(destination);

    final unsubscribe = _subscriptions.remove(destination);
    if (unsubscribe != null) {
      unsubscribe();
    }
  }

  /// 메시지 전송
  void sendMessage({
    required int roomId,
    required String content,
    required int senderId,
  }) {
    if (_stompClient == null || !_stompClient!.connected) {
      return;
    }

    final destination = '/app/chat/rooms/$roomId/messages';
    final body = jsonEncode({
      'content': content,
      'senderId': senderId,
    });

    _stompClient!.send(
      destination: destination,
      body: body,
    );
  }

  /// 이미지 메시지 전송
  void sendImageMessage({
    required int roomId,
    required String imageKey,
    required int senderId,
  }) {
    if (_stompClient == null || !_stompClient!.connected) {
      return;
    }

    final destination = '/app/chat/rooms/$roomId/messages';
    // content에도 이미지 키를 포함시켜 broadcast 시 표시 가능하도록 함
    final body = jsonEncode({
      'content': imageKey,
      'senderId': senderId,
      'imageKeys': [imageKey],
    });

    _stompClient!.send(
      destination: destination,
      body: body,
    );
  }

  void _onConnect(StompFrame frame) {
    _reconnectAttempts = 0;
    _updateState(WebSocketConnectionState.connected);

    // Completer 완료
    if (_connectCompleter != null && !_connectCompleter!.isCompleted) {
      _connectCompleter!.complete();
    }

    // 대기 중인 구독 처리
    final pending = Map<String, void Function(Map<String, dynamic>)>.from(
        _pendingSubscriptions);
    _pendingSubscriptions.clear();

    for (final entry in pending.entries) {
      _doSubscribe(entry.key, entry.value);
    }
  }

  void _onDisconnect(StompFrame frame) {
    _updateState(WebSocketConnectionState.disconnected);
    _attemptReconnect();
  }

  void _onStompError(StompFrame frame) {
    _updateState(WebSocketConnectionState.error);
    if (_connectCompleter != null && !_connectCompleter!.isCompleted) {
      _connectCompleter!.completeError('STOMP error');
    }
    _attemptReconnect();
  }

  void _onWebSocketError(dynamic error) {
    _updateState(WebSocketConnectionState.error);
    if (_connectCompleter != null && !_connectCompleter!.isCompleted) {
      _connectCompleter!.completeError(error);
    }
    _attemptReconnect();
  }

  void _attemptReconnect() {
    if (_reconnectAttempts >= _maxReconnectAttempts) {
      return;
    }

    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(_reconnectDelay, () {
      _reconnectAttempts++;
      _currentState = WebSocketConnectionState.disconnected; // reset for connect()
      connect();
    });
  }

  void _updateState(WebSocketConnectionState state) {
    _currentState = state;
    _connectionStateController.add(state);
  }

  void dispose() {
    disconnect();
    _connectionStateController.close();
  }
}
