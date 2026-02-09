// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'companion_detail_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$companionDetailNotifierHash() =>
    r'd77535c5c6f66d10719641b75a440c9b80760c87';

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

abstract class _$CompanionDetailNotifier
    extends BuildlessAutoDisposeNotifier<CompanionDetailState> {
  late final int companionId;

  CompanionDetailState build(
    int companionId,
  );
}

/// See also [CompanionDetailNotifier].
@ProviderFor(CompanionDetailNotifier)
const companionDetailNotifierProvider = CompanionDetailNotifierFamily();

/// See also [CompanionDetailNotifier].
class CompanionDetailNotifierFamily extends Family<CompanionDetailState> {
  /// See also [CompanionDetailNotifier].
  const CompanionDetailNotifierFamily();

  /// See also [CompanionDetailNotifier].
  CompanionDetailNotifierProvider call(
    int companionId,
  ) {
    return CompanionDetailNotifierProvider(
      companionId,
    );
  }

  @override
  CompanionDetailNotifierProvider getProviderOverride(
    covariant CompanionDetailNotifierProvider provider,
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
  String? get name => r'companionDetailNotifierProvider';
}

/// See also [CompanionDetailNotifier].
class CompanionDetailNotifierProvider extends AutoDisposeNotifierProviderImpl<
    CompanionDetailNotifier, CompanionDetailState> {
  /// See also [CompanionDetailNotifier].
  CompanionDetailNotifierProvider(
    int companionId,
  ) : this._internal(
          () => CompanionDetailNotifier()..companionId = companionId,
          from: companionDetailNotifierProvider,
          name: r'companionDetailNotifierProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$companionDetailNotifierHash,
          dependencies: CompanionDetailNotifierFamily._dependencies,
          allTransitiveDependencies:
              CompanionDetailNotifierFamily._allTransitiveDependencies,
          companionId: companionId,
        );

  CompanionDetailNotifierProvider._internal(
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
  CompanionDetailState runNotifierBuild(
    covariant CompanionDetailNotifier notifier,
  ) {
    return notifier.build(
      companionId,
    );
  }

  @override
  Override overrideWith(CompanionDetailNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: CompanionDetailNotifierProvider._internal(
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
  AutoDisposeNotifierProviderElement<CompanionDetailNotifier,
      CompanionDetailState> createElement() {
    return _CompanionDetailNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CompanionDetailNotifierProvider &&
        other.companionId == companionId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, companionId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin CompanionDetailNotifierRef
    on AutoDisposeNotifierProviderRef<CompanionDetailState> {
  /// The parameter `companionId` of this provider.
  int get companionId;
}

class _CompanionDetailNotifierProviderElement
    extends AutoDisposeNotifierProviderElement<CompanionDetailNotifier,
        CompanionDetailState> with CompanionDetailNotifierRef {
  _CompanionDetailNotifierProviderElement(super.provider);

  @override
  int get companionId =>
      (origin as CompanionDetailNotifierProvider).companionId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
