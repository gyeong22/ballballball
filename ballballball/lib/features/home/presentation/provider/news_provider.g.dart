// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'news_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$homeNewsListHash() => r'8d6e496edb0a734e20d5fbb08af22c06e29ccf45';

/// 뉴스 엔티티를 뉴스 카드용 NewsItem으로 변환하는 Provider
///
/// Copied from [homeNewsList].
@ProviderFor(homeNewsList)
final homeNewsListProvider = AutoDisposeProvider<List<NewsEntity>>.internal(
  homeNewsList,
  name: r'homeNewsListProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$homeNewsListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef HomeNewsListRef = AutoDisposeProviderRef<List<NewsEntity>>;
String _$homeNewsNotifierHash() => r'53035c56e79cf7f9aaf70b1a16380036ca6ec747';

/// 홈 화면 뉴스 Notifier (5개)
///
/// Copied from [HomeNewsNotifier].
@ProviderFor(HomeNewsNotifier)
final homeNewsNotifierProvider =
    AutoDisposeNotifierProvider<HomeNewsNotifier, NewsState>.internal(
  HomeNewsNotifier.new,
  name: r'homeNewsNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$homeNewsNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$HomeNewsNotifier = AutoDisposeNotifier<NewsState>;
String _$newsListNotifierHash() => r'2d3007a3b004ebaa9a8e2e021792d8eeb9cd82e1';

/// 뉴스 목록 화면 Notifier (전체 뉴스)
///
/// Copied from [NewsListNotifier].
@ProviderFor(NewsListNotifier)
final newsListNotifierProvider =
    AutoDisposeNotifierProvider<NewsListNotifier, NewsState>.internal(
  NewsListNotifier.new,
  name: r'newsListNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$newsListNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$NewsListNotifier = AutoDisposeNotifier<NewsState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
