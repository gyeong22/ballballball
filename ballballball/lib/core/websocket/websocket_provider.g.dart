// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'websocket_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$webSocketServiceHash() => r'd6462fe4f515f90eed415430659676fdd18a3bd9';

/// WebSocket 서비스 인스턴스 (deprecated - WebSocketManager 사용 권장)
///
/// Copied from [webSocketService].
@ProviderFor(webSocketService)
final webSocketServiceProvider = Provider<WebSocketService>.internal(
  webSocketService,
  name: r'webSocketServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$webSocketServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef WebSocketServiceRef = ProviderRef<WebSocketService>;
String _$webSocketManagerHash() => r'8b8cbf199a0dab6785d4dceffd2b8767e74df2f5';

/// WebSocket 서비스를 토큰과 함께 초기화하는 Provider
///
/// Copied from [WebSocketManager].
@ProviderFor(WebSocketManager)
final webSocketManagerProvider =
    NotifierProvider<WebSocketManager, WebSocketService?>.internal(
  WebSocketManager.new,
  name: r'webSocketManagerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$webSocketManagerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$WebSocketManager = Notifier<WebSocketService?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
