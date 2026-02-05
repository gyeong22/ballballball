import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/data_source/community_data_source.dart';
import '../../data/data_source/community_data_source_impl.dart';
import '../../../../core/providers/dio_provider.dart';
import '../../data/repository/community_repository_impl.dart';
import '../../domain/entity/community_post_entity.dart';
import '../../domain/entity/community_reaction_entity.dart';
import '../../domain/repository/community_repository.dart';
import '../../domain/usecase/community_usecase.dart';
import 'community_list_state.dart';

part 'community_list_provider.g.dart';

@Riverpod(keepAlive: true)
class CommunityReactionOverrides extends _$CommunityReactionOverrides {
  @override
  Map<int, CommunityReactionEntity> build() => {};

  void set(int postId, CommunityReactionEntity reaction) {
    state = {...state, postId: reaction};
  }

  void remove(int postId) {
    final newState = Map<int, CommunityReactionEntity>.from(state);
    newState.remove(postId);
    state = newState;
  }

  void clear() {
    state = {};
  }
}

/// 댓글 좋아요 상태 오버라이드 (화면 이동 후에도 유지)
@Riverpod(keepAlive: true)
class CommunityCommentLikeOverrides extends _$CommunityCommentLikeOverrides {
  @override
  Map<int, ({int likeCount, bool isLiked, DateTime updatedAt})> build() => {};

  void set(int commentId, {required int likeCount, required bool isLiked, required DateTime updatedAt}) {
    state = {...state, commentId: (likeCount: likeCount, isLiked: isLiked, updatedAt: updatedAt)};
  }

  void removeAll(List<int> commentIds) {
    final newState = Map<int, ({int likeCount, bool isLiked, DateTime updatedAt})>.from(state);
    for (final id in commentIds) {
      newState.remove(id);
    }
    state = newState;
  }
}


@riverpod
CommunityDataSource communityDataSource(CommunityDataSourceRef ref) {
  final dio = ref.watch(dioProvider);
  return CommunityDataSourceImpl(dio);
}

@riverpod
CommunityRepository communityRepository(CommunityRepositoryRef ref) {
  return CommunityRepositoryImpl(ref.watch(communityDataSourceProvider));
}

@riverpod
CommunityUseCase communityUseCase(CommunityUseCaseRef ref) {
  return CommunityUseCase(ref.watch(communityRepositoryProvider));
}

@riverpod
class CommunityListNotifier extends _$CommunityListNotifier {
  static const int _pageSize = 30;

  @override
  CommunityListState build() {
    return const CommunityListState();
  }

  String _sortToApi(PostSort sort) {
    return sort == PostSort.hot ? 'HOT' : 'LATEST';
  }

  Future<void> loadPosts({bool refresh = false}) async {
    // refresh: true일 때는 로딩 중이어도 강제로 새로고침
    if (!refresh && (state.isLoading || state.isLoadingMore)) {
      return;
    }

    if (refresh) {
      // 새로고침 시 오버라이드 초기화 (서버 데이터 그대로 반영)
      ref.read(communityReactionOverridesProvider.notifier).clear();
      state = state.copyWith(
        isLoading: true,
        isLoadingMore: false,
        errorMessage: null,
        nextCursor: null,
        hasMore: true,
        posts: const [],
      );
    } else {
      state = state.copyWith(isLoading: true, errorMessage: null);
    }

    try {
      final result = await ref.read(communityUseCaseProvider).fetchPosts(
        sort: _sortToApi(state.sort),
        cursor: refresh ? null : state.nextCursor,
        size: _pageSize,
      );

      final posts = refresh
          ? result.posts
          : [...state.posts, ...result.posts];
      final effectivePosts = _applyOverridesToPosts(posts);

      state = state.copyWith(
        isLoading: false,
        isInitialized: true,
        posts: effectivePosts,
        nextCursor: result.nextCursor,
        hasMore: result.hasMore,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isInitialized: true,
        errorMessage: e.toString(),
      );
    }
  }

  void changeSort(PostSort sort) {
    if (state.sort == sort) return;
    state = state.copyWith(sort: sort);
    loadPosts(refresh: true);
  }

  /// 백그라운드에서 조용히 갱신 (깜빡임 없음)
  Future<void> silentRefresh() async {
    if (state.isLoading || state.isLoadingMore) return;

    try {
      // 오버라이드 초기화 (서버 데이터 그대로 반영)
      ref.read(communityReactionOverridesProvider.notifier).clear();

      final result = await ref.read(communityUseCaseProvider).fetchPosts(
        sort: _sortToApi(state.sort),
        cursor: null,
        size: _pageSize,
      );

      state = state.copyWith(
        posts: result.posts,  // 서버 데이터 그대로 사용
        nextCursor: result.nextCursor,
        hasMore: result.hasMore,
      );
    } catch (_) {
      // 조용히 실패
    }
  }

  Future<void> loadMore() async {
    if (!state.hasMore || state.isLoading || state.isLoadingMore) {
      return;
    }

    state = state.copyWith(isLoadingMore: true, errorMessage: null);

    try {
      final result = await ref.read(communityUseCaseProvider).fetchPosts(
        sort: _sortToApi(state.sort),
        cursor: state.nextCursor,
        size: _pageSize,
      );

      state = state.copyWith(
        isLoadingMore: false,
        posts: _applyOverridesToPosts([...state.posts, ...result.posts]),
        nextCursor: result.nextCursor,
        hasMore: result.hasMore,
      );
    } catch (e) {
      state = state.copyWith(isLoadingMore: false, errorMessage: e.toString());
    }
  }

  Future<void> toggleReaction({
    required int postId,
    required String type,
  }) async {
    final index = state.posts.indexWhere((post) => post.id == postId);
    if (index == -1) {
      return;
    }

    final target = state.posts[index];
    final optimistic = _applyLocalToggle(target, type);
    final optimisticPosts = [...state.posts];
    optimisticPosts[index] = optimistic;
    state = state.copyWith(posts: optimisticPosts);
    _setReactionOverrideFromPost(postId, optimistic);

    try {
      final reaction = await ref
          .read(communityUseCaseProvider)
          .toggleReaction(postId, type);
      final latestPosts = [...state.posts];
      final latestIndex = latestPosts.indexWhere((post) => post.id == postId);
      if (latestIndex != -1) {
        final latest = latestPosts[latestIndex];
        latestPosts[latestIndex] = CommunityPostEntity(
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
        state = state.copyWith(posts: latestPosts);
        _setReactionOverride(postId, reaction);
      }
    } catch (_) {
      // ignore for now
    }
  }

  CommunityPostEntity _applyLocalToggle(
      CommunityPostEntity post,
      String type,
      ) {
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

  void applyReactionSnapshot({
    required int postId,
    required int likeCount,
    required String? myReaction,
  }) {
    final index = state.posts.indexWhere((post) => post.id == postId);
    if (index == -1) {
      return;
    }

    final target = state.posts[index];
    final updated = CommunityPostEntity(
      id: target.id,
      title: target.title,
      content: target.content,
      category: target.category,
      categoryId: target.categoryId,
      images: target.images,
      author: target.author,
      viewCount: target.viewCount,
      commentCount: target.commentCount,
      likeCount: likeCount,
      myReaction: myReaction,
      status: target.status,
      createdAt: target.createdAt,
      updatedAt: target.updatedAt,
    );

    final nextPosts = [...state.posts];
    nextPosts[index] = updated;
    state = state.copyWith(posts: nextPosts);
    _setReactionOverride(
      postId,
      CommunityReactionEntity(
        postId: postId,
        myReaction: myReaction,
        viewCount: target.viewCount,
        likeCount: likeCount,
        commentCount: target.commentCount,
      ),
    );
  }

  void updateCommentCount({
    required int postId,
    required int delta,
  }) {
    if (delta == 0) return;
    final index = state.posts.indexWhere((post) => post.id == postId);
    if (index == -1) return;

    final target = state.posts[index];
    final nextCount = target.commentCount + delta;
    final updated = CommunityPostEntity(
      id: target.id,
      title: target.title,
      content: target.content,
      category: target.category,
      categoryId: target.categoryId,
      images: target.images,
      author: target.author,
      viewCount: target.viewCount,
      commentCount: nextCount < 0 ? 0 : nextCount,
      likeCount: target.likeCount,
      myReaction: target.myReaction,
      status: target.status,
      createdAt: target.createdAt,
      updatedAt: target.updatedAt,
    );

    final nextPosts = [...state.posts];
    nextPosts[index] = updated;
    state = state.copyWith(posts: nextPosts);
  }

  void _setReactionOverride(int postId, CommunityReactionEntity reaction) {
    ref.read(communityReactionOverridesProvider.notifier).set(postId, reaction);
  }

  void _setReactionOverrideFromPost(
      int postId,
      CommunityPostEntity post,
      ) {
    _setReactionOverride(
      postId,
      CommunityReactionEntity(
        postId: postId,
        myReaction: post.myReaction,
        viewCount: post.viewCount,
        likeCount: post.likeCount,
        commentCount: post.commentCount,
      ),
    );
  }

  List<CommunityPostEntity> _applyOverridesToPosts(
    List<CommunityPostEntity> posts,
  ) {
    final overrides = ref.read(communityReactionOverridesProvider);
    if (overrides.isEmpty) {
      return posts;
    }

    return posts.map((post) {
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
    }).toList();
  }
}
