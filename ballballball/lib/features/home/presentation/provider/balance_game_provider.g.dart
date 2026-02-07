// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'balance_game_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$balanceGameNotifierHash() =>
    r'445abd9e370c19d0611ff533f9bd06ccad37acc8';

/// 홈 화면 밸런스 게임 Notifier
///
/// Copied from [BalanceGameNotifier].
@ProviderFor(BalanceGameNotifier)
final balanceGameNotifierProvider =
    AutoDisposeNotifierProvider<BalanceGameNotifier, BalanceGameState>.internal(
  BalanceGameNotifier.new,
  name: r'balanceGameNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$balanceGameNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$BalanceGameNotifier = AutoDisposeNotifier<BalanceGameState>;
String _$balanceGameListNotifierHash() =>
    r'cbc1f02249c1ce3b98df17ed3db8b2969719b8aa';

/// 밸런스 게임 목록 Notifier (전체보기용)
///
/// Copied from [BalanceGameListNotifier].
@ProviderFor(BalanceGameListNotifier)
final balanceGameListNotifierProvider = AutoDisposeNotifierProvider<
    BalanceGameListNotifier, BalanceGameListState>.internal(
  BalanceGameListNotifier.new,
  name: r'balanceGameListNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$balanceGameListNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$BalanceGameListNotifier = AutoDisposeNotifier<BalanceGameListState>;
String _$balanceGameDetailNotifierHash() =>
    r'4a7b9fae95c7dd6561c070fc5be595b6ffd200bd';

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

abstract class _$BalanceGameDetailNotifier
    extends BuildlessAutoDisposeNotifier<BalanceGameDetailState> {
  late final int postId;

  BalanceGameDetailState build(
    int postId,
  );
}

/// 밸런스 게임 상세 화면 Notifier
///
/// Copied from [BalanceGameDetailNotifier].
@ProviderFor(BalanceGameDetailNotifier)
const balanceGameDetailNotifierProvider = BalanceGameDetailNotifierFamily();

/// 밸런스 게임 상세 화면 Notifier
///
/// Copied from [BalanceGameDetailNotifier].
class BalanceGameDetailNotifierFamily extends Family<BalanceGameDetailState> {
  /// 밸런스 게임 상세 화면 Notifier
  ///
  /// Copied from [BalanceGameDetailNotifier].
  const BalanceGameDetailNotifierFamily();

  /// 밸런스 게임 상세 화면 Notifier
  ///
  /// Copied from [BalanceGameDetailNotifier].
  BalanceGameDetailNotifierProvider call(
    int postId,
  ) {
    return BalanceGameDetailNotifierProvider(
      postId,
    );
  }

  @override
  BalanceGameDetailNotifierProvider getProviderOverride(
    covariant BalanceGameDetailNotifierProvider provider,
  ) {
    return call(
      provider.postId,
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
  String? get name => r'balanceGameDetailNotifierProvider';
}

/// 밸런스 게임 상세 화면 Notifier
///
/// Copied from [BalanceGameDetailNotifier].
class BalanceGameDetailNotifierProvider extends AutoDisposeNotifierProviderImpl<
    BalanceGameDetailNotifier, BalanceGameDetailState> {
  /// 밸런스 게임 상세 화면 Notifier
  ///
  /// Copied from [BalanceGameDetailNotifier].
  BalanceGameDetailNotifierProvider(
    int postId,
  ) : this._internal(
          () => BalanceGameDetailNotifier()..postId = postId,
          from: balanceGameDetailNotifierProvider,
          name: r'balanceGameDetailNotifierProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$balanceGameDetailNotifierHash,
          dependencies: BalanceGameDetailNotifierFamily._dependencies,
          allTransitiveDependencies:
              BalanceGameDetailNotifierFamily._allTransitiveDependencies,
          postId: postId,
        );

  BalanceGameDetailNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.postId,
  }) : super.internal();

  final int postId;

  @override
  BalanceGameDetailState runNotifierBuild(
    covariant BalanceGameDetailNotifier notifier,
  ) {
    return notifier.build(
      postId,
    );
  }

  @override
  Override overrideWith(BalanceGameDetailNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: BalanceGameDetailNotifierProvider._internal(
        () => create()..postId = postId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        postId: postId,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<BalanceGameDetailNotifier,
      BalanceGameDetailState> createElement() {
    return _BalanceGameDetailNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is BalanceGameDetailNotifierProvider && other.postId == postId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, postId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin BalanceGameDetailNotifierRef
    on AutoDisposeNotifierProviderRef<BalanceGameDetailState> {
  /// The parameter `postId` of this provider.
  int get postId;
}

class _BalanceGameDetailNotifierProviderElement
    extends AutoDisposeNotifierProviderElement<BalanceGameDetailNotifier,
        BalanceGameDetailState> with BalanceGameDetailNotifierRef {
  _BalanceGameDetailNotifierProviderElement(super.provider);

  @override
  int get postId => (origin as BalanceGameDetailNotifierProvider).postId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
