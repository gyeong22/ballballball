// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$myChatRoomsHash() => r'687edb466af28b5e4f0343623f2e84141c417efe';

/// 내 채팅방 목록 Provider
///
/// Copied from [myChatRooms].
@ProviderFor(myChatRooms)
final myChatRoomsProvider =
    AutoDisposeFutureProvider<List<ChatRoomListItemDto>>.internal(
  myChatRooms,
  name: r'myChatRoomsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$myChatRoomsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef MyChatRoomsRef
    = AutoDisposeFutureProviderRef<List<ChatRoomListItemDto>>;
String _$unreadChatCountHash() => r'0d5dadcb69735ea7521b4b68cb0e62e1e24ceae7';

/// 읽지 않은 채팅 메시지 총 수 Provider
///
/// Copied from [unreadChatCount].
@ProviderFor(unreadChatCount)
final unreadChatCountProvider = AutoDisposeFutureProvider<int>.internal(
  unreadChatCount,
  name: r'unreadChatCountProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$unreadChatCountHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef UnreadChatCountRef = AutoDisposeFutureProviderRef<int>;
String _$openChatRoomsHash() => r'69bc7f847a6e9927b052d94dc5aec5ec2ae013e1';

/// 오픈 채팅방 목록 Provider (AsyncNotifier로 생성/참여 기능 포함)
///
/// Copied from [OpenChatRooms].
@ProviderFor(OpenChatRooms)
final openChatRoomsProvider = AutoDisposeAsyncNotifierProvider<OpenChatRooms,
    List<OpenChatRoomDto>>.internal(
  OpenChatRooms.new,
  name: r'openChatRoomsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$openChatRoomsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$OpenChatRooms = AutoDisposeAsyncNotifier<List<OpenChatRoomDto>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
