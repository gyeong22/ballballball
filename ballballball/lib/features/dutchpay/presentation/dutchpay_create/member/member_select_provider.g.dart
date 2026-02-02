// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_select_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$memberSelectNotifierHash() =>
    r'31e9acbbcc0eaccf4159501b4b376182f8d0c5c4';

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

  MemberSelectState build(
    int companionId,
  );
}

/// 인원선택 Notifier (companionId를 파라미터로 받아 해당 동행의 참가자를 가져옴)
///
/// Copied from [MemberSelectNotifier].
@ProviderFor(MemberSelectNotifier)
const memberSelectNotifierProvider = MemberSelectNotifierFamily();

/// 인원선택 Notifier (companionId를 파라미터로 받아 해당 동행의 참가자를 가져옴)
///
/// Copied from [MemberSelectNotifier].
class MemberSelectNotifierFamily extends Family<MemberSelectState> {
  /// 인원선택 Notifier (companionId를 파라미터로 받아 해당 동행의 참가자를 가져옴)
  ///
  /// Copied from [MemberSelectNotifier].
  const MemberSelectNotifierFamily();

  /// 인원선택 Notifier (companionId를 파라미터로 받아 해당 동행의 참가자를 가져옴)
  ///
  /// Copied from [MemberSelectNotifier].
  MemberSelectNotifierProvider call(
    int companionId,
  ) {
    return MemberSelectNotifierProvider(
      companionId,
    );
  }

  @override
  MemberSelectNotifierProvider getProviderOverride(
    covariant MemberSelectNotifierProvider provider,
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
  String? get name => r'memberSelectNotifierProvider';
}

/// 인원선택 Notifier (companionId를 파라미터로 받아 해당 동행의 참가자를 가져옴)
///
/// Copied from [MemberSelectNotifier].
class MemberSelectNotifierProvider extends AutoDisposeNotifierProviderImpl<
    MemberSelectNotifier, MemberSelectState> {
  /// 인원선택 Notifier (companionId를 파라미터로 받아 해당 동행의 참가자를 가져옴)
  ///
  /// Copied from [MemberSelectNotifier].
  MemberSelectNotifierProvider(
    int companionId,
  ) : this._internal(
          () => MemberSelectNotifier()..companionId = companionId,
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
        );

  MemberSelectNotifierProvider._internal(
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
  MemberSelectState runNotifierBuild(
    covariant MemberSelectNotifier notifier,
  ) {
    return notifier.build(
      companionId,
    );
  }

  @override
  Override overrideWith(MemberSelectNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: MemberSelectNotifierProvider._internal(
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
  AutoDisposeNotifierProviderElement<MemberSelectNotifier, MemberSelectState>
      createElement() {
    return _MemberSelectNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MemberSelectNotifierProvider &&
        other.companionId == companionId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, companionId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin MemberSelectNotifierRef
    on AutoDisposeNotifierProviderRef<MemberSelectState> {
  /// The parameter `companionId` of this provider.
  int get companionId;
}

class _MemberSelectNotifierProviderElement
    extends AutoDisposeNotifierProviderElement<MemberSelectNotifier,
        MemberSelectState> with MemberSelectNotifierRef {
  _MemberSelectNotifierProviderElement(super.provider);

  @override
  int get companionId => (origin as MemberSelectNotifierProvider).companionId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
