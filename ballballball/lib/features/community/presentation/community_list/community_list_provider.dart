import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/data_source/community_data_source.dart';
import '../../data/data_source/community_data_source_impl.dart';
import '../../../../core/providers/dio_provider.dart';
import '../../data/repository/community_repository_impl.dart';
import '../../domain/entity/community_post_entity.dart';
import '../../domain/repository/community_repository.dart';
import '../../domain/usecase/community_usecase.dart';
import 'community_list_state.dart';

part 'community_list_provider.g.dart';

/// 게시글 좋아요 상태 오버라이드 (댓글처럼 Record 타입 사용)
@Riverpod(keepAlive: true)
class CommunityReactionOverrides extends _$CommunityReactionOverrides {
  @override
  Map<int, ({String? myReaction, int likeCount})> build() => {};

  void set(int postId, {String? myReaction, required int likeCount}) {
    state = {...state, postId: (myReaction: myReaction, likeCount: likeCount)};
  }

  void remove(int postId) {
    final newState = Map<int, ({String? myReaction, int likeCount})>.from(state);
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
    // 댓글 provider처럼 build()에서 직접 로드 (override 적용됨)
    _loadInitial();
    return const CommunityListState(isLoading: true);
  }

  Future<void> _loadInitial() async {
    try {
      final result = await ref.read(communityUseCaseProvider).fetchPosts(
        sort: 'LATEST',
        size: _pageSize,
      );
      final posts = _mergeServerDataWithOverrides(result.posts);
      state = state.copyWith(
        isLoading: false,
        isInitialized: true,
        posts: posts,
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

  String _sortToApi(PostSort sort) {
    return sort == PostSort.hot ? 'HOT' : 'LATEST';
  }

  Future<void> loadPosts({bool refresh = false}) async {
    // refresh: true일 때는 로딩 중이어도 강제로 새로고침
    if (!refresh && (state.isLoading || state.isLoadingMore)) {
      return;
    }

    if (refresh) {
      // 새로고침 시에도 myReaction 오버라이드는 유지 (서버가 myReaction을 반환하지 않으므로)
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

      final List<CommunityPostEntity> effectivePosts;
      if (refresh) {
        // 새로고침: 서버 likeCount 사용, 오버라이드 myReaction 유지
        effectivePosts = _mergeServerDataWithOverrides(result.posts);
      } else if (state.posts.isEmpty) {
        // 초기 로드: 서버 likeCount 사용, 오버라이드 myReaction 유지
        effectivePosts = _mergeServerDataWithOverrides(result.posts);
      } else {
        // 추가 로드 (페이지네이션): 기존 게시물 유지 + 새 게시물 병합
        final newPosts = _mergeServerDataWithOverrides(result.posts);
        effectivePosts = [...state.posts, ...newPosts];
      }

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
      final result = await ref.read(communityUseCaseProvider).fetchPosts(
        sort: _sortToApi(state.sort),
        cursor: null,
        size: _pageSize,
      );

      // likeCount는 서버 값 사용, myReaction은 오버라이드 유지
      final effectivePosts = _mergeServerDataWithOverrides(result.posts);

      state = state.copyWith(
        posts: effectivePosts,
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

      final newPosts = _mergeServerDataWithOverrides(result.posts);
      state = state.copyWith(
        isLoadingMore: false,
        posts: [...state.posts, ...newPosts],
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
        _setReactionOverride(
          postId,
          myReaction: reaction.myReaction,
          likeCount: reaction.likeCount,
        );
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
      myReaction: myReaction,
      likeCount: likeCount,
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

  void _setReactionOverride(int postId, {String? myReaction, required int likeCount}) {
    ref.read(communityReactionOverridesProvider.notifier).set(
      postId,
      myReaction: myReaction,
      likeCount: likeCount,
    );
  }

  void _setReactionOverrideFromPost(
      int postId,
      CommunityPostEntity post,
      ) {
    _setReactionOverride(
      postId,
      myReaction: post.myReaction,
      likeCount: post.likeCount,
    );
  }

  /// 서버 데이터의 likeCount 사용, 오버라이드의 myReaction 유지
  List<CommunityPostEntity> _mergeServerDataWithOverrides(
    List<CommunityPostEntity> serverPosts,
  ) {
    final overrides = ref.read(communityReactionOverridesProvider);
    if (overrides.isEmpty) {
      return serverPosts;
    }

    return serverPosts.map((post) {
      final override = overrides[post.id];
      if (override == null) {
        return post;
      }
      // 서버의 likeCount 사용, 오버라이드의 myReaction만 적용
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
        likeCount: post.likeCount,  // 서버 값 사용
        myReaction: override.myReaction,  // 오버라이드 유지
        status: post.status,
        createdAt: post.createdAt,
        updatedAt: post.updatedAt,
      );
    }).toList();
  }
}
