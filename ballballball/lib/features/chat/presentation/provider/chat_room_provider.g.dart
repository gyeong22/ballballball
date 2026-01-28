// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_room_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$chatRoomNotifierHash() => r'48488c12b4804ca77e7f62ccb9161694dd16fc77';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$ChatRoomNotifier
    extends BuildlessAutoDisposeNotifier<ChatRoomState> {
  late final int companionId;

  ChatRoomState build(
    int companionId,
  );
}

/// 채팅방 Notifier
///
/// Copied from [ChatRoomNotifier].
@ProviderFor(ChatRoomNotifier)
const chatRoomNotifierProvider = ChatRoomNotifierFamily();

/// 채팅방 Notifier
///
/// Copied from [ChatRoomNotifier].
class ChatRoomNotifierFamily extends Family<ChatRoomState> {
  /// 채팅방 Notifier
  ///
  /// Copied from [ChatRoomNotifier].
  const ChatRoomNotifierFamily();

  /// 채팅방 Notifier
  ///
  /// Copied from [ChatRoomNotifier].
  ChatRoomNotifierProvider call(
    int companionId,
  ) {
    return ChatRoomNotifierProvider(
      companionId,
    );
  }

  @override
  ChatRoomNotifierProvider getProviderOverride(
    covariant ChatRoomNotifierProvider provider,
  ) {
    return call(
      provider.companionId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'chatRoomNotifierProvider';
}

/// 채팅방 Notifier
///
/// Copied from [ChatRoomNotifier].
class ChatRoomNotifierProvider
    extends AutoDisposeNotifierProviderImpl<ChatRoomNotifier, ChatRoomState> {
  /// 채팅방 Notifier
  ///
  /// Copied from [ChatRoomNotifier].
  ChatRoomNotifierProvider(
    int companionId,
  ) : this._internal(
          () => ChatRoomNotifier()..companionId = companionId,
          from: chatRoomNotifierProvider,
          name: r'chatRoomNotifierProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$chatRoomNotifierHash,
          dependencies: ChatRoomNotifierFamily._dependencies,
          allTransitiveDependencies:
              ChatRoomNotifierFamily._allTransitiveDependencies,
          companionId: companionId,
        );

  ChatRoomNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.companionId,
  }) : super.internal();

  final int companionId;

  @override
  ChatRoomState runNotifierBuild(
    covariant ChatRoomNotifier notifier,
  ) {
    return notifier.build(
      companionId,
    );
  }

  @override
  Override overrideWith(ChatRoomNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: ChatRoomNotifierProvider._internal(
        () => create()..companionId = companionId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        companionId: companionId,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<ChatRoomNotifier, ChatRoomState>
      createElement() {
    return _ChatRoomNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ChatRoomNotifierProvider &&
        other.companionId == companionId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, companionId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin ChatRoomNotifierRef on AutoDisposeNotifierProviderRef<ChatRoomState> {
  /// The parameter `companionId` of this provider.
  int get companionId;
}

class _ChatRoomNotifierProviderElement
    extends AutoDisposeNotifierProviderElement<ChatRoomNotifier, ChatRoomState>
    with ChatRoomNotifierRef {
  _ChatRoomNotifierProviderElement(super.provider);

  @override
  int get companionId => (origin as ChatRoomNotifierProvider).companionId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
