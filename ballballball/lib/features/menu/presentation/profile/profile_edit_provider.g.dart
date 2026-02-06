// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_edit_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$profileEditNotifierHash() =>
    r'2dc541010ff7a66ee7a50b0e40ca799e9558dc94';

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

abstract class _$ProfileEditNotifier
    extends BuildlessAutoDisposeNotifier<ProfileEditState> {
  late final String? initialNickname;
  late final String? initialComment;
  late final String? initialProfileImageUrl;

  ProfileEditState build({
    String? initialNickname,
    String? initialComment,
    String? initialProfileImageUrl,
  });
}

/// See also [ProfileEditNotifier].
@ProviderFor(ProfileEditNotifier)
const profileEditNotifierProvider = ProfileEditNotifierFamily();

/// See also [ProfileEditNotifier].
class ProfileEditNotifierFamily extends Family<ProfileEditState> {
  /// See also [ProfileEditNotifier].
  const ProfileEditNotifierFamily();

  /// See also [ProfileEditNotifier].
  ProfileEditNotifierProvider call({
    String? initialNickname,
    String? initialComment,
    String? initialProfileImageUrl,
  }) {
    return ProfileEditNotifierProvider(
      initialNickname: initialNickname,
      initialComment: initialComment,
      initialProfileImageUrl: initialProfileImageUrl,
    );
  }

  @override
  ProfileEditNotifierProvider getProviderOverride(
    covariant ProfileEditNotifierProvider provider,
  ) {
    return call(
      initialNickname: provider.initialNickname,
      initialComment: provider.initialComment,
      initialProfileImageUrl: provider.initialProfileImageUrl,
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
  String? get name => r'profileEditNotifierProvider';
}

/// See also [ProfileEditNotifier].
class ProfileEditNotifierProvider extends AutoDisposeNotifierProviderImpl<
    ProfileEditNotifier, ProfileEditState> {
  /// See also [ProfileEditNotifier].
  ProfileEditNotifierProvider({
    String? initialNickname,
    String? initialComment,
    String? initialProfileImageUrl,
  }) : this._internal(
          () => ProfileEditNotifier()
            ..initialNickname = initialNickname
            ..initialComment = initialComment
            ..initialProfileImageUrl = initialProfileImageUrl,
          from: profileEditNotifierProvider,
          name: r'profileEditNotifierProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$profileEditNotifierHash,
          dependencies: ProfileEditNotifierFamily._dependencies,
          allTransitiveDependencies:
              ProfileEditNotifierFamily._allTransitiveDependencies,
          initialNickname: initialNickname,
          initialComment: initialComment,
          initialProfileImageUrl: initialProfileImageUrl,
        );

  ProfileEditNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.initialNickname,
    required this.initialComment,
    required this.initialProfileImageUrl,
  }) : super.internal();

  final String? initialNickname;
  final String? initialComment;
  final String? initialProfileImageUrl;

  @override
  ProfileEditState runNotifierBuild(
    covariant ProfileEditNotifier notifier,
  ) {
    return notifier.build(
      initialNickname: initialNickname,
      initialComment: initialComment,
      initialProfileImageUrl: initialProfileImageUrl,
    );
  }

  @override
  Override overrideWith(ProfileEditNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: ProfileEditNotifierProvider._internal(
        () => create()
          ..initialNickname = initialNickname
          ..initialComment = initialComment
          ..initialProfileImageUrl = initialProfileImageUrl,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        initialNickname: initialNickname,
        initialComment: initialComment,
        initialProfileImageUrl: initialProfileImageUrl,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<ProfileEditNotifier, ProfileEditState>
      createElement() {
    return _ProfileEditNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ProfileEditNotifierProvider &&
        other.initialNickname == initialNickname &&
        other.initialComment == initialComment &&
        other.initialProfileImageUrl == initialProfileImageUrl;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, initialNickname.hashCode);
    hash = _SystemHash.combine(hash, initialComment.hashCode);
    hash = _SystemHash.combine(hash, initialProfileImageUrl.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin ProfileEditNotifierRef
    on AutoDisposeNotifierProviderRef<ProfileEditState> {
  /// The parameter `initialNickname` of this provider.
  String? get initialNickname;

  /// The parameter `initialComment` of this provider.
  String? get initialComment;

  /// The parameter `initialProfileImageUrl` of this provider.
  String? get initialProfileImageUrl;
}

class _ProfileEditNotifierProviderElement
    extends AutoDisposeNotifierProviderElement<ProfileEditNotifier,
        ProfileEditState> with ProfileEditNotifierRef {
  _ProfileEditNotifierProviderElement(super.provider);

  @override
  String? get initialNickname =>
      (origin as ProfileEditNotifierProvider).initialNickname;
  @override
  String? get initialComment =>
      (origin as ProfileEditNotifierProvider).initialComment;
  @override
  String? get initialProfileImageUrl =>
      (origin as ProfileEditNotifierProvider).initialProfileImageUrl;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
