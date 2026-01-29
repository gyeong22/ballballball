import 'dart:async';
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

  final _connectionStateController = StreamController<WebSocketConnectionState>.broadcast();
  Stream<WebSocketConnectionState> get connectionState => _connectionStateController.stream;

  WebSocketConnectionState _currentState = WebSocketConnectionState.disconnected;
  WebSocketConnectionState get currentState => _currentState;

  // 재연결 관련
  Timer? _reconnectTimer;
  int _reconnectAttempts = 0;
  static const int _maxReconnectAttempts = 5;
  static const Duration _reconnectDelay = Duration(seconds: 3);

  WebSocketService({
    required this.baseUrl,
    required this.getAccessToken,
  });

  /// WebSocket 연결
  void connect() {
    if (_currentState == WebSocketConnectionState.connecting ||
        _currentState == WebSocketConnectionState.connected) {
      return;
    }

    _updateState(WebSocketConnectionState.connecting);

    final token = getAccessToken();
    if (token.isEmpty) {
      _updateState(WebSocketConnectionState.error);
      return;
    }

    // HTTP URL을 WebSocket URL로 변환
    final wsUrl = baseUrl
        .replaceFirst('http://', 'ws://')
        .replaceFirst('https://', 'wss://');

    // 쿼리 파라미터로 토큰 전달 (SockJS 호환)
    final wsUrlWithToken = '$wsUrl$_wsEndpoint?token=$token';

    _stompClient = StompClient(
      config: StompConfig.sockJS(
        url: wsUrlWithToken,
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
  }

  /// WebSocket 연결 해제
  void disconnect() {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _reconnectAttempts = 0;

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
  void subscribeToRoom(int roomId, void Function(Map<String, dynamic>) onMessage) {
    final destination = '/topic/chat/rooms/$roomId';

    if (_subscriptions.containsKey(destination)) {
      return; // 이미 구독 중
    }

    if (_stompClient == null || !_stompClient!.connected) {
      // 연결되면 구독하도록 대기
      return;
    }

    final unsubscribe = _stompClient!.subscribe(
      destination: destination,
      callback: (frame) {
        if (frame.body != null) {
          try {
            final json = _parseJson(frame.body!);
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
    final body = '{"content": "$content", "senderId": $senderId}';

    _stompClient!.send(
      destination: destination,
      body: body,
    );
  }

  void _onConnect(StompFrame frame) {
    _reconnectAttempts = 0;
    _updateState(WebSocketConnectionState.connected);
  }

  void _onDisconnect(StompFrame frame) {
    _updateState(WebSocketConnectionState.disconnected);
    _attemptReconnect();
  }

  void _onStompError(StompFrame frame) {
    _updateState(WebSocketConnectionState.error);
    _attemptReconnect();
  }

  void _onWebSocketError(dynamic error) {
    _updateState(WebSocketConnectionState.error);
    _attemptReconnect();
  }

  void _attemptReconnect() {
    if (_reconnectAttempts >= _maxReconnectAttempts) {
      return;
    }

    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(_reconnectDelay, () {
      _reconnectAttempts++;
      connect();
    });
  }

  void _updateState(WebSocketConnectionState state) {
    _currentState = state;
    _connectionStateController.add(state);
  }

  Map<String, dynamic> _parseJson(String jsonStr) {
    // 간단한 JSON 파싱 (dart:convert 사용 시 import 필요)
    final Map<String, dynamic> result = {};

    // JSON 문자열에서 중괄호 제거
    var str = jsonStr.trim();
    if (str.startsWith('{')) str = str.substring(1);
    if (str.endsWith('}')) str = str.substring(0, str.length - 1);

    // 키-값 쌍 파싱
    final regex = RegExp(r'"(\w+)":\s*("([^"]*)"|([\d.]+)|(true|false|null))');
    for (final match in regex.allMatches(str)) {
      final key = match.group(1)!;
      if (match.group(3) != null) {
        result[key] = match.group(3); // 문자열 값
      } else if (match.group(4) != null) {
        final numStr = match.group(4)!;
        result[key] = numStr.contains('.') ? double.parse(numStr) : int.parse(numStr);
      } else if (match.group(5) != null) {
        final boolStr = match.group(5)!;
        if (boolStr == 'null') {
          result[key] = null;
        } else {
          result[key] = boolStr == 'true';
        }
      }
    }

    return result;
  }

  void dispose() {
    disconnect();
    _connectionStateController.close();
  }
}
