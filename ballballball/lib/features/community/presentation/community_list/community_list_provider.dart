import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/data_source/community_data_source.dart';
import '../../data/data_source/mock_community_data_source.dart';
import '../../data/repository/community_repository_impl.dart';
import '../../domain/entity/community_post_entity.dart';
import '../../domain/entity/community_reaction_entity.dart';
import '../../domain/repository/community_repository.dart';
import '../../domain/usecase/community_usecase.dart';
import 'community_list_state.dart';

part 'community_list_provider.g.dart';

final _mockCommunityDataSource = MockCommunityDataSource();

@riverpod
class CommunityReactionOverrides extends _$CommunityReactionOverrides {
  @override
  Map<int, CommunityReactionEntity> build() => {};

  void set(int postId, CommunityReactionEntity reaction) {
    state = {...state, postId: reaction};
  }
}

@riverpod
CommunityDataSource communityDataSource(CommunityDataSourceRef ref) {
  return _mockCommunityDataSource;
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
  static const int _pageSize = 10;

  @override
  CommunityListState build() {
    return const CommunityListState();
  }

  String _sortToApi(PostSort sort) {
    return sort == PostSort.hot ? 'hot' : 'new';
  }

  Future<void> loadPosts({bool refresh = false}) async {
    if (state.isLoading || state.isLoadingMore) {
      return;
    }

    if (refresh) {
      state = state.copyWith(
        isLoading: true,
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

  void changeSort(PostSort sort) {
    if (state.sort == sort) return;
    state = state.copyWith(sort: sort);
    loadPosts(refresh: true);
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
        posts: [...state.posts, ...result.posts],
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
    _setReactionOverrideFromPost(postId, optimistic, type);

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

  void applyReactionSnapshot({
    required int postId,
    required int likeCount,
    required int dislikeCount,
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
      images: target.images,
      author: target.author,
      viewCount: target.viewCount,
      commentCount: target.commentCount,
      likeCount: likeCount,
      dislikeCount: dislikeCount,
      myReaction: myReaction,
      createdAt: target.createdAt,
      updatedAt: target.updatedAt,
    );

    final nextPosts = [...state.posts];
    nextPosts[index] = updated;
    state = state.copyWith(posts: nextPosts);
    _setReactionOverride(
      postId,
      CommunityReactionEntity(
        reacted: myReaction != null,
        reactionType: myReaction,
        likeCount: likeCount,
        dislikeCount: dislikeCount,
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
      images: target.images,
      author: target.author,
      viewCount: target.viewCount,
      commentCount: nextCount < 0 ? 0 : nextCount,
      likeCount: target.likeCount,
      dislikeCount: target.dislikeCount,
      myReaction: target.myReaction,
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
      String requestedType,
      ) {
    _setReactionOverride(
      postId,
      CommunityReactionEntity(
        reacted: post.myReaction == requestedType,
        reactionType: post.myReaction,
        likeCount: post.likeCount,
        dislikeCount: post.dislikeCount,
      ),
    );
  }
}
