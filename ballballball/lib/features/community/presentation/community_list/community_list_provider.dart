import 'package:riverpod/riverpod.dart';

import '../../data/data_source/community_data_source.dart';
import '../../data/data_source/mock_community_data_source.dart';
import '../../data/repository/community_repository_impl.dart';
import '../../domain/entity/community_post_entity.dart';
import '../../domain/entity/community_reaction_entity.dart';
import '../../domain/repository/community_repository.dart';
import '../../domain/usecase/community_usecase.dart';
import 'community_list_state.dart';

final communityReactionOverridesProvider =
    StateProvider<Map<int, CommunityReactionEntity>>((ref) => {});

final communityDataSourceProvider = Provider<CommunityDataSource>((ref) {
  return MockCommunityDataSource();
  // TODO: Replace with CommunityDataSourceImpl when API is ready.
});

final communityRepositoryProvider = Provider<CommunityRepository>((ref) {
  return CommunityRepositoryImpl(ref.watch(communityDataSourceProvider));
});

final communityUseCaseProvider = Provider<CommunityUseCase>((ref) {
  return CommunityUseCase(ref.watch(communityRepositoryProvider));
});

final communityListNotifierProvider =
NotifierProvider<CommunityListNotifier, CommunityListState>(
  CommunityListNotifier.new,
);

class CommunityListNotifier extends Notifier<CommunityListState> {
  static const int _pageSize = 10;

  @override
  CommunityListState build() {
    return const CommunityListState();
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
        sort: 'new',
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

  Future<void> loadMore() async {
    if (!state.hasMore || state.isLoading || state.isLoadingMore) {
      return;
    }

    state = state.copyWith(isLoadingMore: true, errorMessage: null);

    try {
      final result = await ref.read(communityUseCaseProvider).fetchPosts(
        sort: 'new',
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
    _setReactionOverrideFromPost(ref, postId, optimistic, type);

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
        _setReactionOverride(ref, postId, reaction);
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
}

void _setReactionOverride(
  Ref ref,
  int postId,
  CommunityReactionEntity reaction,
) {
  final current = ref.read(communityReactionOverridesProvider);
  final next = Map<int, CommunityReactionEntity>.from(current);
  next[postId] = reaction;
  ref.read(communityReactionOverridesProvider.notifier).state = next;
}

void _setReactionOverrideFromPost(
  Ref ref,
  int postId,
  CommunityPostEntity post,
  String requestedType,
) {
  _setReactionOverride(
    ref,
    postId,
    CommunityReactionEntity(
      reacted: post.myReaction == requestedType,
      reactionType: post.myReaction,
      likeCount: post.likeCount,
      dislikeCount: post.dislikeCount,
    ),
  );
}
