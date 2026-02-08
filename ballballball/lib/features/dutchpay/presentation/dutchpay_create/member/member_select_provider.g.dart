// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_select_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$memberSelectNotifierHash() =>
    r'9ac65eb228467ed30824c05d25de07fcdbd209d1';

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

abstract class _$MemberSelectNotifier
    extends BuildlessAutoDisposeNotifier<MemberSelectState> {
  late final int companionId;
  late final int roomId;

  MemberSelectState build(
    int companionId,
    int roomId,
  );
}

/// 인원선택 Notifier (companionId와 roomId를 파라미터로 받아 해당 채팅방의 참가자를 가져옴)
///
/// Copied from [MemberSelectNotifier].
@ProviderFor(MemberSelectNotifier)
const memberSelectNotifierProvider = MemberSelectNotifierFamily();

/// 인원선택 Notifier (companionId와 roomId를 파라미터로 받아 해당 채팅방의 참가자를 가져옴)
///
/// Copied from [MemberSelectNotifier].
class MemberSelectNotifierFamily extends Family<MemberSelectState> {
  /// 인원선택 Notifier (companionId와 roomId를 파라미터로 받아 해당 채팅방의 참가자를 가져옴)
  ///
  /// Copied from [MemberSelectNotifier].
  const MemberSelectNotifierFamily();

  /// 인원선택 Notifier (companionId와 roomId를 파라미터로 받아 해당 채팅방의 참가자를 가져옴)
  ///
  /// Copied from [MemberSelectNotifier].
  MemberSelectNotifierProvider call(
    int companionId,
    int roomId,
  ) {
    return MemberSelectNotifierProvider(
      companionId,
      roomId,
    );
  }

  @override
  MemberSelectNotifierProvider getProviderOverride(
    covariant MemberSelectNotifierProvider provider,
  ) {
    return call(
      provider.companionId,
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
  String? get name => r'memberSelectNotifierProvider';
}

/// 인원선택 Notifier (companionId와 roomId를 파라미터로 받아 해당 채팅방의 참가자를 가져옴)
///
/// Copied from [MemberSelectNotifier].
class MemberSelectNotifierProvider extends AutoDisposeNotifierProviderImpl<
    MemberSelectNotifier, MemberSelectState> {
  /// 인원선택 Notifier (companionId와 roomId를 파라미터로 받아 해당 채팅방의 참가자를 가져옴)
  ///
  /// Copied from [MemberSelectNotifier].
  MemberSelectNotifierProvider(
    int companionId,
    int roomId,
  ) : this._internal(
          () => MemberSelectNotifier()
            ..companionId = companionId
            ..roomId = roomId,
          from: memberSelectNotifierProvider,
          name: r'memberSelectNotifierProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$memberSelectNotifierHash,
          dependencies: MemberSelectNotifierFamily._dependencies,
          allTransitiveDependencies:
              MemberSelectNotifierFamily._allTransitiveDependencies,
          companionId: companionId,
          roomId: roomId,
        );

  MemberSelectNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.companionId,
    required this.roomId,
  }) : super.internal();

  final int companionId;
  final int roomId;

  @override
  MemberSelectState runNotifierBuild(
    covariant MemberSelectNotifier notifier,
  ) {
    return notifier.build(
      companionId,
      roomId,
    );
  }

  @override
  Override overrideWith(MemberSelectNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: MemberSelectNotifierProvider._internal(
        () => create()
          ..companionId = companionId
          ..roomId = roomId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        companionId: companionId,
        roomId: roomId,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<MemberSelectNotifier, MemberSelectState>
      createElement() {
    return _MemberSelectNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MemberSelectNotifierProvider &&
        other.companionId == companionId &&
        other.roomId == roomId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, companionId.hashCode);
    hash = _SystemHash.combine(hash, roomId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin MemberSelectNotifierRef
    on AutoDisposeNotifierProviderRef<MemberSelectState> {
  /// The parameter `companionId` of this provider.
  int get companionId;

  /// The parameter `roomId` of this provider.
  int get roomId;
}

class _MemberSelectNotifierProviderElement
    extends AutoDisposeNotifierProviderElement<MemberSelectNotifier,
        MemberSelectState> with MemberSelectNotifierRef {
  _MemberSelectNotifierProviderElement(super.provider);

  @override
  int get companionId => (origin as MemberSelectNotifierProvider).companionId;
  @override
  int get roomId => (origin as MemberSelectNotifierProvider).roomId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
