// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$ticketListNotifierHash() =>
    r'e9cd2eb8b57bf38b53fcb75ddd98bb03519ae8d7';

/// 티켓 목록 Notifier
///
/// Copied from [TicketListNotifier].
@ProviderFor(TicketListNotifier)
final ticketListNotifierProvider =
    AutoDisposeNotifierProvider<TicketListNotifier, TicketListState>.internal(
  TicketListNotifier.new,
  name: r'ticketListNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$ticketListNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$TicketListNotifier = AutoDisposeNotifier<TicketListState>;
String _$ticketDetailNotifierHash() =>
    r'9a783772de4cd8fcb81d920f570ce2c3bc436951';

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

abstract class _$TicketDetailNotifier
    extends BuildlessAutoDisposeNotifier<TicketDetailState> {
  late final int attendanceId;

  TicketDetailState build(
    int attendanceId,
  );
}

/// 티켓 상세 Notifier
///
/// Copied from [TicketDetailNotifier].
@ProviderFor(TicketDetailNotifier)
const ticketDetailNotifierProvider = TicketDetailNotifierFamily();

/// 티켓 상세 Notifier
///
/// Copied from [TicketDetailNotifier].
class TicketDetailNotifierFamily extends Family<TicketDetailState> {
  /// 티켓 상세 Notifier
  ///
  /// Copied from [TicketDetailNotifier].
  const TicketDetailNotifierFamily();

  /// 티켓 상세 Notifier
  ///
  /// Copied from [TicketDetailNotifier].
  TicketDetailNotifierProvider call(
    int attendanceId,
  ) {
    return TicketDetailNotifierProvider(
      attendanceId,
    );
  }

  @override
  TicketDetailNotifierProvider getProviderOverride(
    covariant TicketDetailNotifierProvider provider,
  ) {
    return call(
      provider.attendanceId,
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
  String? get name => r'ticketDetailNotifierProvider';
}

/// 티켓 상세 Notifier
///
/// Copied from [TicketDetailNotifier].
class TicketDetailNotifierProvider extends AutoDisposeNotifierProviderImpl<
    TicketDetailNotifier, TicketDetailState> {
  /// 티켓 상세 Notifier
  ///
  /// Copied from [TicketDetailNotifier].
  TicketDetailNotifierProvider(
    int attendanceId,
  ) : this._internal(
          () => TicketDetailNotifier()..attendanceId = attendanceId,
          from: ticketDetailNotifierProvider,
          name: r'ticketDetailNotifierProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$ticketDetailNotifierHash,
          dependencies: TicketDetailNotifierFamily._dependencies,
          allTransitiveDependencies:
              TicketDetailNotifierFamily._allTransitiveDependencies,
          attendanceId: attendanceId,
        );

  TicketDetailNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.attendanceId,
  }) : super.internal();

  final int attendanceId;

  @override
  TicketDetailState runNotifierBuild(
    covariant TicketDetailNotifier notifier,
  ) {
    return notifier.build(
      attendanceId,
    );
  }

  @override
  Override overrideWith(TicketDetailNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: TicketDetailNotifierProvider._internal(
        () => create()..attendanceId = attendanceId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        attendanceId: attendanceId,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<TicketDetailNotifier, TicketDetailState>
      createElement() {
    return _TicketDetailNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is TicketDetailNotifierProvider &&
        other.attendanceId == attendanceId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, attendanceId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin TicketDetailNotifierRef
    on AutoDisposeNotifierProviderRef<TicketDetailState> {
  /// The parameter `attendanceId` of this provider.
  int get attendanceId;
}

class _TicketDetailNotifierProviderElement
    extends AutoDisposeNotifierProviderElement<TicketDetailNotifier,
        TicketDetailState> with TicketDetailNotifierRef {
  _TicketDetailNotifierProviderElement(super.provider);

  @override
  int get attendanceId => (origin as TicketDetailNotifierProvider).attendanceId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
