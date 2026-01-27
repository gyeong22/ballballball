import 'package:riverpod/riverpod.dart';

import '../../domain/entity/community_comment_create_entity.dart';
import '../../domain/entity/community_comment_entity.dart';
import '../../domain/entity/community_comment_update_entity.dart';
import '../../domain/entity/community_post_entity.dart';
import '../community_list/community_list_provider.dart';
import 'community_detail_state.dart';

final communityDetailNotifierProvider = NotifierProvider.family<
    CommunityDetailNotifier, CommunityDetailState, int>(
  CommunityDetailNotifier.new,
);

class CommunityDetailNotifier
    extends FamilyNotifier<CommunityDetailState, int> {
  late int _postId;

  @override
  CommunityDetailState build(int postId) {
    _postId = postId;
    state = const CommunityDetailState(isLoading: true);
    _load();
    return state;
  }

  Future<void> _load() async {
    try {
      final post = await ref
          .read(communityUseCaseProvider)
          .fetchPostDetail(_postId);
      state = state.copyWith(isLoading: false, post: post, errorMessage: null);

      final comments = await ref
          .read(communityUseCaseProvider)
          .fetchComments(_postId);
      state = state.copyWith(
        comments: comments.comments,
        commentsNextCursor: comments.nextCursor,
        commentsHasMore: comments.hasMore,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _mapErrorMessage(e),
      );
    }
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    await _load();
  }

  Future<void> createComment(String content) async {
    final trimmed = content.trim();
    if (trimmed.isEmpty) {
      return;
    }

    try {
      final created = await ref.read(communityUseCaseProvider).createComment(
        _postId,
        CommunityCommentCreateEntity(
          content: trimmed,
          parentCommentId: null,
        ),
      );
      state = state.copyWith(
        comments: [created, ...state.comments],
      );
      _updatePostCommentCount(1);
      ref
          .read(communityListNotifierProvider.notifier)
          .updateCommentCount(postId: _postId, delta: 1);
    } catch (e) {
      state = state.copyWith(errorMessage: e.toString());
    }
  }

  Future<void> updateComment(int commentId, String content) async {
    final trimmed = content.trim();
    if (trimmed.isEmpty) {
      return;
    }

    try {
      final updated = await ref.read(communityUseCaseProvider).updateComment(
        commentId,
        CommunityCommentUpdateEntity(content: trimmed),
      );
      final nextComments = state.comments
          .map((comment) => comment.id == commentId ? updated : comment)
          .toList();
      state = state.copyWith(comments: nextComments);
    } catch (e) {
      state = state.copyWith(errorMessage: e.toString());
    }
  }

  Future<void> deleteComment(int commentId) async {
    try {
      await ref.read(communityUseCaseProvider).deleteComment(commentId);
      state = state.copyWith(
        comments:
        state.comments.where((comment) => comment.id != commentId).toList(),
      );
      _updatePostCommentCount(-1);
      ref
          .read(communityListNotifierProvider.notifier)
          .updateCommentCount(postId: _postId, delta: -1);
    } catch (e) {
      state = state.copyWith(errorMessage: e.toString());
    }
  }

  void toggleCommentLike(int commentId) {
    final updated = state.comments.map((comment) {
      if (comment.id != commentId) {
        return comment;
      }

      final nextLiked = !comment.isLiked;
      final nextCount =
      nextLiked ? comment.likeCount + 1 : (comment.likeCount - 1).clamp(0, comment.likeCount);

      return CommunityCommentEntity(
        id: comment.id,
        postId: comment.postId,
        author: comment.author,
        content: comment.content,
        likeCount: nextCount,
        isLiked: nextLiked,
        parentCommentId: comment.parentCommentId,
        createdAt: comment.createdAt,
        updatedAt: comment.updatedAt,
      );
    }).toList();

    state = state.copyWith(comments: updated);
  }

  Future<void> toggleReaction(String type, {bool sendRequest = true}) async {
    final current = state.post;
    if (current == null) {
      return;
    }

    final optimistic = _applyLocalToggle(current, type);
    state = state.copyWith(post: optimistic);
    ref.read(communityListNotifierProvider.notifier).applyReactionSnapshot(
      postId: optimistic.id,
      likeCount: optimistic.likeCount,
      dislikeCount: optimistic.dislikeCount,
      myReaction: optimistic.myReaction,
    );

    if (sendRequest) {
      try {
        final reaction = await ref
            .read(communityUseCaseProvider)
            .toggleReaction(_postId, type);
        final latest = state.post;
        if (latest != null) {
          final synced = CommunityPostEntity(
            id: latest.id,
            title: latest.title,
            content: latest.content,
            category: latest.category,
            images: latest.images,
            author: latest.author,
            viewCount: latest.viewCount,
            commentCount: latest.commentCount,
            likeCount: reaction.likeCount,
            dislikeCount: reaction.dislikeCount,
            myReaction: reaction.reactionType,
            createdAt: latest.createdAt,
            updatedAt: latest.updatedAt,
          );
          state = state.copyWith(post: synced);
          ref.read(communityListNotifierProvider.notifier).applyReactionSnapshot(
            postId: synced.id,
            likeCount: synced.likeCount,
            dislikeCount: synced.dislikeCount,
            myReaction: synced.myReaction,
          );
        }
      } catch (_) {
        // ignore for now
      }
    }
  }

  CommunityPostEntity _applyLocalToggle(
      CommunityPostEntity post,
      String type,
      ) {
    final current = post.myReaction;
    var likeCount = post.likeCount;
    var dislikeCount = post.dislikeCount;
    String? nextReaction;

    if (current == type) {
      nextReaction = null;
      if (current == 'LIKE') {
        likeCount = _decrement(likeCount);
      } else if (current == 'DISLIKE') {
        dislikeCount = _decrement(dislikeCount);
      }
    } else {
      if (current == 'LIKE') {
        likeCount = _decrement(likeCount);
      } else if (current == 'DISLIKE') {
        dislikeCount = _decrement(dislikeCount);
      }
      nextReaction = type;
      if (nextReaction == 'LIKE') {
        likeCount += 1;
      } else if (nextReaction == 'DISLIKE') {
        dislikeCount += 1;
      }
    }

    return CommunityPostEntity(
      id: post.id,
      title: post.title,
      content: post.content,
      category: post.category,
      images: post.images,
      author: post.author,
      viewCount: post.viewCount,
      commentCount: post.commentCount,
      likeCount: likeCount,
      dislikeCount: dislikeCount,
      myReaction: nextReaction,
      createdAt: post.createdAt,
      updatedAt: post.updatedAt,
    );
  }

  int _decrement(int value) => value > 0 ? value - 1 : 0;

  String _mapErrorMessage(Object error) {
    final raw = error.toString();
    final lower = raw.toLowerCase();
    if (raw.contains('Post not found') || lower.contains('404')) {
      return '삭제되었거나 존재하지 않는 게시글입니다.';
    }
    if (lower.contains('403') || lower.contains('forbidden')) {
      return '게시글을 볼 권한이 없습니다.';
    }
    return '게시글을 불러오지 못했습니다.';
  }

  Future<void> loadMoreComments() async {
    if (!state.commentsHasMore || state.isLoadingCommentsMore) {
      return;
    }

    state = state.copyWith(isLoadingCommentsMore: true);
    try {
      final result = await ref.read(communityUseCaseProvider).fetchComments(
        _postId,
        cursor: state.commentsNextCursor,
      );
      state = state.copyWith(
        isLoadingCommentsMore: false,
        comments: [...state.comments, ...result.comments],
        commentsNextCursor: result.nextCursor,
        commentsHasMore: result.hasMore,
      );
    } catch (e) {
      state = state.copyWith(
        isLoadingCommentsMore: false,
        errorMessage: e.toString(),
      );
    }
  }

  void _updatePostCommentCount(int delta) {
    final post = state.post;
    if (post == null) {
      return;
    }
    final nextCount = post.commentCount + delta;
    final updatedCount = nextCount < 0 ? 0 : nextCount;
    state = state.copyWith(
      post: CommunityPostEntity(
        id: post.id,
        title: post.title,
        content: post.content,
        category: post.category,
        images: post.images,
        author: post.author,
        viewCount: post.viewCount,
        commentCount: updatedCount,
        likeCount: post.likeCount,
        dislikeCount: post.dislikeCount,
        myReaction: post.myReaction,
        createdAt: post.createdAt,
        updatedAt: post.updatedAt,
      ),
    );
  }
}
