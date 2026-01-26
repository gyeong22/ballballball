import '../../domain/entity/community_comment_entity.dart';
import '../../domain/entity/community_post_entity.dart';

class CommunityDetailState {
  final bool isLoading;
  final bool isLoadingCommentsMore;
  final CommunityPostEntity? post;
  final List<CommunityCommentEntity> comments;
  final String? commentsNextCursor;
  final bool commentsHasMore;
  final String? errorMessage;

  const CommunityDetailState({
    this.isLoading = false,
    this.isLoadingCommentsMore = false,
    this.post,
    this.comments = const [],
    this.commentsNextCursor,
    this.commentsHasMore = false,
    this.errorMessage,
  });

  CommunityDetailState copyWith({
    bool? isLoading,
    bool? isLoadingCommentsMore,
    CommunityPostEntity? post,
    List<CommunityCommentEntity>? comments,
    String? commentsNextCursor,
    bool? commentsHasMore,
    String? errorMessage,
  }) {
    return CommunityDetailState(
      isLoading: isLoading ?? this.isLoading,
      isLoadingCommentsMore:
          isLoadingCommentsMore ?? this.isLoadingCommentsMore,
      post: post ?? this.post,
      comments: comments ?? this.comments,
      commentsNextCursor: commentsNextCursor ?? this.commentsNextCursor,
      commentsHasMore: commentsHasMore ?? this.commentsHasMore,
      errorMessage: errorMessage,
    );
  }
}
