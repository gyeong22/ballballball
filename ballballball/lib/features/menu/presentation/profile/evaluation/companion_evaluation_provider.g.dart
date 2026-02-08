// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'companion_evaluation_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$companionEvaluationNotifierHash() =>
    r'a58e83bfc384e909b3e088ad7d61388595e3be69';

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

abstract class _$CompanionEvaluationNotifier
    extends BuildlessAutoDisposeNotifier<CompanionEvaluationState> {
  late final int companionId;

  CompanionEvaluationState build(
    int companionId,
  );
}

/// 동행 평가 Notifier (companionId를 파라미터로 받아 해당 동행의 참가자를 가져옴)
///
/// Copied from [CompanionEvaluationNotifier].
@ProviderFor(CompanionEvaluationNotifier)
const companionEvaluationNotifierProvider = CompanionEvaluationNotifierFamily();

/// 동행 평가 Notifier (companionId를 파라미터로 받아 해당 동행의 참가자를 가져옴)
///
/// Copied from [CompanionEvaluationNotifier].
class CompanionEvaluationNotifierFamily
    extends Family<CompanionEvaluationState> {
  /// 동행 평가 Notifier (companionId를 파라미터로 받아 해당 동행의 참가자를 가져옴)
  ///
  /// Copied from [CompanionEvaluationNotifier].
  const CompanionEvaluationNotifierFamily();

  /// 동행 평가 Notifier (companionId를 파라미터로 받아 해당 동행의 참가자를 가져옴)
  ///
  /// Copied from [CompanionEvaluationNotifier].
  CompanionEvaluationNotifierProvider call(
    int companionId,
  ) {
    return CompanionEvaluationNotifierProvider(
      companionId,
    );
  }

  @override
  CompanionEvaluationNotifierProvider getProviderOverride(
    covariant CompanionEvaluationNotifierProvider provider,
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
  String? get name => r'companionEvaluationNotifierProvider';
}

/// 동행 평가 Notifier (companionId를 파라미터로 받아 해당 동행의 참가자를 가져옴)
///
/// Copied from [CompanionEvaluationNotifier].
class CompanionEvaluationNotifierProvider
    extends AutoDisposeNotifierProviderImpl<CompanionEvaluationNotifier,
        CompanionEvaluationState> {
  /// 동행 평가 Notifier (companionId를 파라미터로 받아 해당 동행의 참가자를 가져옴)
  ///
  /// Copied from [CompanionEvaluationNotifier].
  CompanionEvaluationNotifierProvider(
    int companionId,
  ) : this._internal(
          () => CompanionEvaluationNotifier()..companionId = companionId,
          from: companionEvaluationNotifierProvider,
          name: r'companionEvaluationNotifierProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$companionEvaluationNotifierHash,
          dependencies: CompanionEvaluationNotifierFamily._dependencies,
          allTransitiveDependencies:
              CompanionEvaluationNotifierFamily._allTransitiveDependencies,
          companionId: companionId,
        );

  CompanionEvaluationNotifierProvider._internal(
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
  CompanionEvaluationState runNotifierBuild(
    covariant CompanionEvaluationNotifier notifier,
  ) {
    return notifier.build(
      companionId,
    );
  }

  @override
  Override overrideWith(CompanionEvaluationNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: CompanionEvaluationNotifierProvider._internal(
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
  AutoDisposeNotifierProviderElement<CompanionEvaluationNotifier,
      CompanionEvaluationState> createElement() {
    return _CompanionEvaluationNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CompanionEvaluationNotifierProvider &&
        other.companionId == companionId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, companionId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin CompanionEvaluationNotifierRef
    on AutoDisposeNotifierProviderRef<CompanionEvaluationState> {
  /// The parameter `companionId` of this provider.
  int get companionId;
}

class _CompanionEvaluationNotifierProviderElement
    extends AutoDisposeNotifierProviderElement<CompanionEvaluationNotifier,
        CompanionEvaluationState> with CompanionEvaluationNotifierRef {
  _CompanionEvaluationNotifierProviderElement(super.provider);

  @override
  int get companionId =>
      (origin as CompanionEvaluationNotifierProvider).companionId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
