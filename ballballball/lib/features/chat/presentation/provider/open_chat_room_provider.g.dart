// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_chat_room_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$openChatRoomNotifierHash() =>
    r'cfbab9d87261d5134e10092f951163d1b67f59e3';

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

abstract class _$OpenChatRoomNotifier
    extends BuildlessAutoDisposeNotifier<OpenChatRoomState> {
  late final int roomId;

  OpenChatRoomState build(
    int roomId,
  );
}

/// 오픈 채팅방 Notifier
///
/// Copied from [OpenChatRoomNotifier].
@ProviderFor(OpenChatRoomNotifier)
const openChatRoomNotifierProvider = OpenChatRoomNotifierFamily();

/// 오픈 채팅방 Notifier
///
/// Copied from [OpenChatRoomNotifier].
class OpenChatRoomNotifierFamily extends Family<OpenChatRoomState> {
  /// 오픈 채팅방 Notifier
  ///
  /// Copied from [OpenChatRoomNotifier].
  const OpenChatRoomNotifierFamily();

  /// 오픈 채팅방 Notifier
  ///
  /// Copied from [OpenChatRoomNotifier].
  OpenChatRoomNotifierProvider call(
    int roomId,
  ) {
    return OpenChatRoomNotifierProvider(
      roomId,
    );
  }

  @override
  OpenChatRoomNotifierProvider getProviderOverride(
    covariant OpenChatRoomNotifierProvider provider,
  ) {
    return call(
      provider.roomId,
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
  String? get name => r'openChatRoomNotifierProvider';
}

/// 오픈 채팅방 Notifier
///
/// Copied from [OpenChatRoomNotifier].
class OpenChatRoomNotifierProvider extends AutoDisposeNotifierProviderImpl<
    OpenChatRoomNotifier, OpenChatRoomState> {
  /// 오픈 채팅방 Notifier
  ///
  /// Copied from [OpenChatRoomNotifier].
  OpenChatRoomNotifierProvider(
    int roomId,
  ) : this._internal(
          () => OpenChatRoomNotifier()..roomId = roomId,
          from: openChatRoomNotifierProvider,
          name: r'openChatRoomNotifierProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$openChatRoomNotifierHash,
          dependencies: OpenChatRoomNotifierFamily._dependencies,
          allTransitiveDependencies:
              OpenChatRoomNotifierFamily._allTransitiveDependencies,
          roomId: roomId,
        );

  OpenChatRoomNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.roomId,
  }) : super.internal();

  final int roomId;

  @override
  OpenChatRoomState runNotifierBuild(
    covariant OpenChatRoomNotifier notifier,
  ) {
    return notifier.build(
      roomId,
    );
  }

  @override
  Override overrideWith(OpenChatRoomNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: OpenChatRoomNotifierProvider._internal(
        () => create()..roomId = roomId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        roomId: roomId,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<OpenChatRoomNotifier, OpenChatRoomState>
      createElement() {
    return _OpenChatRoomNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is OpenChatRoomNotifierProvider && other.roomId == roomId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, roomId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin OpenChatRoomNotifierRef
    on AutoDisposeNotifierProviderRef<OpenChatRoomState> {
  /// The parameter `roomId` of this provider.
  int get roomId;
}

class _OpenChatRoomNotifierProviderElement
    extends AutoDisposeNotifierProviderElement<OpenChatRoomNotifier,
        OpenChatRoomState> with OpenChatRoomNotifierRef {
  _OpenChatRoomNotifierProviderElement(super.provider);

  @override
  int get roomId => (origin as OpenChatRoomNotifierProvider).roomId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
