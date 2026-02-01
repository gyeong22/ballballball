// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dutchpay_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$dutchpayDataSourceHash() =>
    r'e0f41c374b3e64739420f5e4a538a8960e0d8773';

/// Mock DataSource Provider (나중에 실제 DataSource로 교체)
///
/// Copied from [dutchpayDataSource].
@ProviderFor(dutchpayDataSource)
final dutchpayDataSourceProvider = Provider<DutchpayDataSource>.internal(
  dutchpayDataSource,
  name: r'dutchpayDataSourceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$dutchpayDataSourceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef DutchpayDataSourceRef = ProviderRef<DutchpayDataSource>;
String _$dutchpayRepositoryHash() =>
    r'0a63e1a55efd4ee4238156ccadaecf9face70b80';

/// Repository Provider
///
/// Copied from [dutchpayRepository].
@ProviderFor(dutchpayRepository)
final dutchpayRepositoryProvider =
    AutoDisposeProvider<DutchpayRepository>.internal(
  dutchpayRepository,
  name: r'dutchpayRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$dutchpayRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef DutchpayRepositoryRef = AutoDisposeProviderRef<DutchpayRepository>;
String _$dutchpayListNotifierHash() =>
    r'145454314eb5cf1bc5247f9688ef81cc831ac939';

/// 더치페이 목록 Notifier
///
/// Copied from [DutchpayListNotifier].
@ProviderFor(DutchpayListNotifier)
final dutchpayListNotifierProvider = AutoDisposeNotifierProvider<
    DutchpayListNotifier, DutchpayListState>.internal(
  DutchpayListNotifier.new,
  name: r'dutchpayListNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$dutchpayListNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$DutchpayListNotifier = AutoDisposeNotifier<DutchpayListState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
