import 'package:riverpod/riverpod.dart';

import '../../domain/entity/community_comment_create_entity.dart';
import '../../domain/entity/community_comment_entity.dart';
import '../../domain/entity/community_comment_update_entity.dart';
import '../../domain/entity/community_post_entity.dart';
import '../community_list/community_list_provider.dart';
import 'community_detail_state.dart';

final communityDetailNotifierProvider = AutoDisposeNotifierProvider.family<
    CommunityDetailNotifier, CommunityDetailState, int>(
  CommunityDetailNotifier.new,
);

class CommunityDetailNotifier
    extends AutoDisposeFamilyNotifier<CommunityDetailState, int> {
  late int _postId;
  bool _isBound = false;

  @override
  CommunityDetailState build(int postId) {
    _postId = postId;
    if (!_isBound) {
      _bindExternalSources();
      _isBound = true;
    }
    state = const CommunityDetailState(isLoading: true);
    _seedFromList();
    _load();
    return state;
  }

  void _bindExternalSources() {
    ref.listen(communityListNotifierProvider, (prev, next) {
      _syncPostFromExternal();
    });
    ref.listen(communityReactionOverridesProvider, (prev, next) {
      _syncPostFromExternal();
    });
  }

  void _seedFromList() {
    final listState = ref.read(communityListNotifierProvider);
    for (final item in listState.posts) {
      if (item.id == _postId) {
        final effective = _applyReactionOverride(_mergeReactionFromList(item));
        state = state.copyWith(post: effective);
        break;
      }
    }
  }

  Future<void> _load() async {
    try {
      final post = await ref
          .read(communityUseCaseProvider)
          .fetchPostDetail(_postId);
      final effectivePost = _applyReactionOverride(_mergeReactionFromList(post));
      state = state.copyWith(isLoading: false, post: effectivePost, errorMessage: null);

      final comments = await ref
          .read(communityUseCaseProvider)
          .fetchComments(_postId);
      state = state.copyWith(
        comments: _applyCommentLikeOverrides(comments.comments),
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
    // 오버라이드 초기화 (서버 데이터 그대로 반영)
    ref.read(communityReactionOverridesProvider.notifier).remove(_postId);
    final commentIds = state.comments.map((c) => c.id).toList();
    ref.read(communityCommentLikeOverridesProvider.notifier).removeAll(commentIds);

    state = state.copyWith(isLoading: true, errorMessage: null);
    await _loadFresh();  // 서버 데이터만 사용 (목록 병합 없음)
  }

  /// 서버 데이터만 사용 (목록 provider 병합 없음)
  Future<void> _loadFresh() async {
    try {
      final post = await ref
          .read(communityUseCaseProvider)
          .fetchPostDetail(_postId);
      // 서버 데이터 그대로 사용 (병합/오버라이드 없음)
      state = state.copyWith(isLoading: false, post: post, errorMessage: null);

      final comments = await ref
          .read(communityUseCaseProvider)
          .fetchComments(_postId);
      state = state.copyWith(
        comments: comments.comments,  // 서버 데이터 그대로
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

  /// 백그라운드에서 조용히 갱신 (깜빡임 없음)
  /// 다른 기기에서 변경된 게시글/댓글/좋아요/삭제 등을 반영
  Future<void> silentRefresh() async {
    if (state.isLoading) return;

    try {
      // 게시글 갱신
      final post = await ref
          .read(communityUseCaseProvider)
          .fetchPostDetail(_postId);
      final effectivePost = _applyReactionOverride(_mergeReactionFromList(post));

      // 댓글 갱신 (새 댓글, 수정, 삭제 반영)
      final comments = await ref
          .read(communityUseCaseProvider)
          .fetchComments(_postId);

      state = state.copyWith(
        post: effectivePost,
        comments: _applyCommentLikeOverrides(comments.comments),
        commentsNextCursor: comments.nextCursor,
        commentsHasMore: comments.hasMore,
      );
    } catch (_) {
      // 조용히 실패
    }
  }

  Future<void> createComment(String content) async {
    final trimmed = content.trim();
    if (trimmed.isEmpty) {
      return;
    }

    try {
      final created = await ref.read(communityUseCaseProvider).createComment(
        _postId,
        CommunityCommentCreateEntity(content: trimmed),
      );
      state = state.copyWith(
        comments: [created, ...state.comments],
        errorMessage: null,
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
      final now = DateTime.now();
      final nextComments = state.comments
          .map((comment) {
            if (comment.id != commentId) return comment;
            return CommunityCommentEntity(
              id: updated.id,
              postId: updated.postId,
              author: updated.author,
              content: updated.content,
              status: updated.status,
              likeCount: updated.likeCount,
              isLiked: updated.isLiked,
              createdAt: updated.createdAt,
              updatedAt: updated.updatedAt,
              // 백엔드가 editedAt을 안 보내도 수정 시 로컬에서 설정
              editedAt: updated.editedAt ?? now,
            );
          })
          .toList();
      state = state.copyWith(comments: nextComments, errorMessage: null);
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
        errorMessage: null,
      );
      _updatePostCommentCount(-1);
      ref
          .read(communityListNotifierProvider.notifier)
          .updateCommentCount(postId: _postId, delta: -1);
    } catch (e) {
      state = state.copyWith(errorMessage: e.toString());
    }
  }

  Future<void> toggleCommentLike(int commentId) async {
    // 원본 댓글 찾기
    final originalIndex = state.comments.indexWhere((c) => c.id == commentId);
    if (originalIndex == -1) return;

    final originalComment = state.comments[originalIndex];
    final originalUpdatedAt = originalComment.updatedAt;

    // 1. 낙관적 업데이트 (즉시 UI 반영)
    final optimisticComments = state.comments.map((comment) {
      if (comment.id != commentId) return comment;
      final newIsLiked = !comment.isLiked;
      final newLikeCount = comment.likeCount + (newIsLiked ? 1 : -1);
      return CommunityCommentEntity(
        id: comment.id,
        postId: comment.postId,
        author: comment.author,
        content: comment.content,
        status: comment.status,
        likeCount: newLikeCount < 0 ? 0 : newLikeCount,
        isLiked: newIsLiked,
        createdAt: comment.createdAt,
        updatedAt: comment.updatedAt,
        editedAt: comment.editedAt,
      );
    }).toList();
    state = state.copyWith(comments: optimisticComments);

    try {
      // 2. API 호출
      final updated = await ref
          .read(communityUseCaseProvider)
          .toggleCommentLike(commentId);

      // 3. 서버 응답으로 최종 업데이트
      final nextComments = state.comments.map((comment) {
        if (comment.id != commentId) return comment;
        return _mergeCommentLikeUpdate(
          original: comment,
          updated: updated,
        );
      }).toList();
      state = state.copyWith(comments: nextComments, errorMessage: null);

      // 댓글 좋아요 상태를 오버라이드에 저장 (화면 이동 후에도 유지)
      ref.read(communityCommentLikeOverridesProvider.notifier).set(
        commentId,
        likeCount: updated.likeCount,
        isLiked: updated.isLiked,
        updatedAt: originalUpdatedAt,
      );
    } catch (e) {
      // 4. 실패 시 원본으로 복원
      final revertedComments = List<CommunityCommentEntity>.from(state.comments);
      revertedComments[originalIndex] = originalComment;
      state = state.copyWith(comments: revertedComments, errorMessage: e.toString());
    }
  }

  Future<void> toggleReaction(String type, {bool sendRequest = true}) async {
    final current = state.post;
    if (current == null) {
      return;
    }

    final previous = current;
    final optimistic = _applyLocalToggle(current, type);
    state = state.copyWith(post: optimistic);
    ref.read(communityListNotifierProvider.notifier).applyReactionSnapshot(
      postId: optimistic.id,
      likeCount: optimistic.likeCount,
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
            categoryId: latest.categoryId,
            images: latest.images,
            author: latest.author,
            viewCount: reaction.viewCount,
            commentCount: reaction.commentCount,
            likeCount: reaction.likeCount,
            myReaction: reaction.myReaction,
            status: latest.status,
            createdAt: latest.createdAt,
            updatedAt: latest.updatedAt,
          );
          state = state.copyWith(post: synced, errorMessage: null);
          ref.read(communityListNotifierProvider.notifier).applyReactionSnapshot(
            postId: synced.id,
            likeCount: synced.likeCount,
            myReaction: synced.myReaction,
          );
        }
      } catch (_) {
        state = state.copyWith(
          post: previous,
          errorMessage: '반응 변경에 실패했습니다.',
        );
        ref.read(communityListNotifierProvider.notifier).applyReactionSnapshot(
          postId: previous.id,
          likeCount: previous.likeCount,
          myReaction: previous.myReaction,
        );
      }
    }
  }

  CommunityPostEntity _applyLocalToggle(CommunityPostEntity post, String type) {
    final current = post.myReaction;
    var likeCount = post.likeCount;
    String? nextReaction;

    if (current == type) {
      // Toggle off
      nextReaction = null;
      if (current == 'LIKE') {
        likeCount = _decrement(likeCount);
      }
    } else {
      // Toggle on or switch
      if (current == 'LIKE') {
        likeCount = _decrement(likeCount);
      }
      nextReaction = type;
      if (nextReaction == 'LIKE') {
        likeCount += 1;
      }
    }

    return CommunityPostEntity(
      id: post.id,
      title: post.title,
      content: post.content,
      category: post.category,
      categoryId: post.categoryId,
      images: post.images,
      author: post.author,
      viewCount: post.viewCount,
      commentCount: post.commentCount,
      likeCount: likeCount,
      myReaction: nextReaction,
      status: post.status,
      createdAt: post.createdAt,
      updatedAt: post.updatedAt,
    );
  }

  int _decrement(int value) => value > 0 ? value - 1 : 0;

  CommunityCommentEntity _mergeCommentLikeUpdate({
    required CommunityCommentEntity original,
    required CommunityCommentEntity updated,
  }) {
    final defaultTime = DateTime.fromMillisecondsSinceEpoch(0);
    final hasValidCreatedAt = updated.createdAt.isAfter(defaultTime);
    final hasValidAuthor =
        updated.author.id != 0 || updated.author.nickname.isNotEmpty;
    final hasValidContent = updated.content.isNotEmpty;

    return CommunityCommentEntity(
      id: original.id,
      postId: original.postId,
      author: hasValidAuthor ? updated.author : original.author,
      content: hasValidContent ? updated.content : original.content,
      status: updated.status.isNotEmpty ? updated.status : original.status,
      likeCount: updated.likeCount,
      isLiked: updated.isLiked,
      createdAt: hasValidCreatedAt ? updated.createdAt : original.createdAt,
      // 좋아요 토글 시에는 원래 updatedAt, editedAt 유지
      updatedAt: original.updatedAt,
      editedAt: original.editedAt,
    );
  }

  String _mapErrorMessage(Object error) {
    final raw = error.toString();
    final lower = raw.toLowerCase();
    if (raw.contains('Post not found') || lower.contains('404')) {
      return '게시글을 찾을 수 없습니다.';
    }
    if (lower.contains('403') || lower.contains('forbidden')) {
      return '접근 권한이 없습니다.';
    }
    return '오류가 발생했습니다.';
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
        comments: [...state.comments, ..._applyCommentLikeOverrides(result.comments)],
        commentsNextCursor: result.nextCursor,
        commentsHasMore: result.hasMore,
        errorMessage: null,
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
        categoryId: post.categoryId,
        images: post.images,
        author: post.author,
        viewCount: post.viewCount,
        commentCount: updatedCount,
        likeCount: post.likeCount,
        myReaction: post.myReaction,
        status: post.status,
        createdAt: post.createdAt,
        updatedAt: post.updatedAt,
      ),
    );
  }

  void _syncPostFromExternal() {
    final post = state.post;
    if (post == null) {
      return;
    }
    final merged = _mergeReactionFromList(post);
    final effective = _applyReactionOverride(merged);
    state = state.copyWith(post: effective);
  }

  CommunityPostEntity _mergeReactionFromList(CommunityPostEntity post) {
    final listState = ref.read(communityListNotifierProvider);
    CommunityPostEntity? listPost;
    for (final item in listState.posts) {
      if (item.id == post.id) {
        listPost = item;
        break;
      }
    }
    if (listPost == null) {
      return post;
    }
    return CommunityPostEntity(
      id: post.id,
      title: post.title,
      content: post.content,
      category: post.category,
      categoryId: post.categoryId,
      images: post.images,
      author: post.author,
      viewCount: post.viewCount,
      commentCount: listPost.commentCount,
      likeCount: listPost.likeCount,
      myReaction: post.myReaction ?? listPost.myReaction,
      status: post.status,
      createdAt: post.createdAt,
      updatedAt: post.updatedAt,
    );
  }

  CommunityPostEntity _applyReactionOverride(CommunityPostEntity post) {
    final overrides = ref.read(communityReactionOverridesProvider);
    final override = overrides[post.id];
    if (override == null) {
      return post;
    }
    return CommunityPostEntity(
      id: post.id,
      title: post.title,
      content: post.content,
      category: post.category,
      categoryId: post.categoryId,
      images: post.images,
      author: post.author,
      viewCount: post.viewCount,
      commentCount: post.commentCount,
      likeCount: override.likeCount,
      myReaction: override.myReaction,
      status: post.status,
      createdAt: post.createdAt,
      updatedAt: post.updatedAt,
    );
  }

  /// 댓글 목록에 좋아요 오버라이드 적용
  List<CommunityCommentEntity> _applyCommentLikeOverrides(
    List<CommunityCommentEntity> comments,
  ) {
    final overrides = ref.read(communityCommentLikeOverridesProvider);
    if (overrides.isEmpty) {
      return comments;
    }

    return comments.map((comment) {
      final override = overrides[comment.id];
      if (override == null) {
        return comment;
      }
      return CommunityCommentEntity(
        id: comment.id,
        postId: comment.postId,
        author: comment.author,
        content: comment.content,
        status: comment.status,
        likeCount: override.likeCount,
        isLiked: override.isLiked,
        createdAt: comment.createdAt,
        updatedAt: override.updatedAt,
        // editedAt은 서버 값 그대로 사용 (실제 내용 수정 시에만 설정됨)
        editedAt: comment.editedAt,
      );
    }).toList();
  }
}
