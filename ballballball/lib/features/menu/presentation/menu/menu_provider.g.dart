// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'menu_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$userProfileHash() => r'c41692b4bde582f9dfcac6f52871f643f377d4ed';

/// 사용자 프로필 정보 Provider (간단한 데이터 접근용)
///
/// Copied from [userProfile].
@ProviderFor(userProfile)
final userProfileProvider = AutoDisposeFutureProvider<UserEntity>.internal(
  userProfile,
  name: r'userProfileProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$userProfileHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef UserProfileRef = AutoDisposeFutureProviderRef<UserEntity>;
String _$menuNotifierHash() => r'1c5ce96b52d4124b6569ac9d3aa5cf3ffe84a272';

/// See also [MenuNotifier].
@ProviderFor(MenuNotifier)
final menuNotifierProvider =
    AutoDisposeNotifierProvider<MenuNotifier, MenuState>.internal(
  MenuNotifier.new,
  name: r'menuNotifierProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$menuNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$MenuNotifier = AutoDisposeNotifier<MenuState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
