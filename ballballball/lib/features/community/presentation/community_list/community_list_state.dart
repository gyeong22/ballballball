import '../../domain/entity/community_post_entity.dart';

class CommunityListState {
  final bool isLoading;
  final bool isLoadingMore;
  final bool isInitialized;
  final List<CommunityPostEntity> posts;
  final String? nextCursor;
  final bool hasMore;
  final String? errorMessage;

  const CommunityListState({
    this.isLoading = false,
    this.isLoadingMore = false,
    this.isInitialized = false,
    this.posts = const [],
    this.nextCursor,
    this.hasMore = true,
    this.errorMessage,
  });

  CommunityListState copyWith({
    bool? isLoading,
    bool? isLoadingMore,
    bool? isInitialized,
    List<CommunityPostEntity>? posts,
    String? nextCursor,
    bool? hasMore,
    String? errorMessage,
  }) {
    return CommunityListState(
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isInitialized: isInitialized ?? this.isInitialized,
      posts: posts ?? this.posts,
      nextCursor: nextCursor ?? this.nextCursor,
      hasMore: hasMore ?? this.hasMore,
      errorMessage: errorMessage,
    );
  }
}
