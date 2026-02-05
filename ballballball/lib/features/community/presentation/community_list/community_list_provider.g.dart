// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$communityDataSourceHash() =>
    r'd423a25be5dfc60cb77faea93e6d9bc2a9fbcf28';

/// See also [communityDataSource].
@ProviderFor(communityDataSource)
final communityDataSourceProvider =
    AutoDisposeProvider<CommunityDataSource>.internal(
  communityDataSource,
  name: r'communityDataSourceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$communityDataSourceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CommunityDataSourceRef = AutoDisposeProviderRef<CommunityDataSource>;
String _$communityRepositoryHash() =>
    r'6fc0107761aaa3fa54dd1a2cc446436a5485e0a0';

/// See also [communityRepository].
@ProviderFor(communityRepository)
final communityRepositoryProvider =
    AutoDisposeProvider<CommunityRepository>.internal(
  communityRepository,
  name: r'communityRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$communityRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CommunityRepositoryRef = AutoDisposeProviderRef<CommunityRepository>;
String _$communityUseCaseHash() => r'46d7940c644a91d3167b053151c3655dd3fcbfae';

/// See also [communityUseCase].
@ProviderFor(communityUseCase)
final communityUseCaseProvider = AutoDisposeProvider<CommunityUseCase>.internal(
  communityUseCase,
  name: r'communityUseCaseProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$communityUseCaseHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CommunityUseCaseRef = AutoDisposeProviderRef<CommunityUseCase>;
String _$communityReactionOverridesHash() =>
    r'006df1aa86f9326b72b3260341d5308c5e922413';

/// 게시글 좋아요 상태 오버라이드 (댓글처럼 Record 타입 사용)
///
/// Copied from [CommunityReactionOverrides].
@ProviderFor(CommunityReactionOverrides)
final communityReactionOverridesProvider = NotifierProvider<
    CommunityReactionOverrides,
    Map<int, ({String? myReaction, int likeCount})>>.internal(
  CommunityReactionOverrides.new,
  name: r'communityReactionOverridesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$communityReactionOverridesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CommunityReactionOverrides
    = Notifier<Map<int, ({String? myReaction, int likeCount})>>;
String _$communityCommentLikeOverridesHash() =>
    r'e1041b91d66106542c95b52d33505e0846f4c21c';

/// 댓글 좋아요 상태 오버라이드 (화면 이동 후에도 유지)
///
/// Copied from [CommunityCommentLikeOverrides].
@ProviderFor(CommunityCommentLikeOverrides)
final communityCommentLikeOverridesProvider = NotifierProvider<
    CommunityCommentLikeOverrides,
    Map<int, ({int likeCount, bool isLiked, DateTime updatedAt})>>.internal(
  CommunityCommentLikeOverrides.new,
  name: r'communityCommentLikeOverridesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$communityCommentLikeOverridesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CommunityCommentLikeOverrides
    = Notifier<Map<int, ({int likeCount, bool isLiked, DateTime updatedAt})>>;
String _$communityListNotifierHash() =>
    r'ab1656d51c06eee1535b72f934854faf3f7ec98c';

/// See also [CommunityListNotifier].
@ProviderFor(CommunityListNotifier)
final communityListNotifierProvider = AutoDisposeNotifierProvider<
    CommunityListNotifier, CommunityListState>.internal(
  CommunityListNotifier.new,
  name: r'communityListNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$communityListNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CommunityListNotifier = AutoDisposeNotifier<CommunityListState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
