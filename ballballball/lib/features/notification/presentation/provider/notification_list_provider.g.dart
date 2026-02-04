// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$unreadNotificationCountHash() =>
    r'8e0fb42185227d26e270fbecd545e3a600a9efae';

/// 읽지 않은 알림 수 Provider
///
/// Copied from [unreadNotificationCount].
@ProviderFor(unreadNotificationCount)
final unreadNotificationCountProvider = AutoDisposeFutureProvider<int>.internal(
  unreadNotificationCount,
  name: r'unreadNotificationCountProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$unreadNotificationCountHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef UnreadNotificationCountRef = AutoDisposeFutureProviderRef<int>;
String _$notificationListNotifierHash() =>
    r'a3f69095dc367a6a8ac828af9494c70f005b7b24';

/// 알림 목록 Provider
///
/// Copied from [NotificationListNotifier].
@ProviderFor(NotificationListNotifier)
final notificationListNotifierProvider = AutoDisposeNotifierProvider<
    NotificationListNotifier, NotificationListState>.internal(
  NotificationListNotifier.new,
  name: r'notificationListNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$notificationListNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$NotificationListNotifier = AutoDisposeNotifier<NotificationListState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
