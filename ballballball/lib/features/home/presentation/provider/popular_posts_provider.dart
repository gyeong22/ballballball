import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../community/data/data_source/community_data_source.dart';
import '../../../community/data/mapper/community_post_mapper.dart';
import '../../../community/domain/entity/community_post_entity.dart';
import '../../../../core/providers/dio_provider.dart';
import '../../../community/data/data_source/community_data_source_impl.dart';

part 'popular_posts_provider.g.dart';

/// 인기 게시글 상태
sealed class PopularPostsState {
  const PopularPostsState();
}

class PopularPostsInitial extends PopularPostsState {
  const PopularPostsInitial();
}

class PopularPostsLoading extends PopularPostsState {
  const PopularPostsLoading();
}

class PopularPostsLoaded extends PopularPostsState {
  final List<CommunityPostEntity> posts;
  const PopularPostsLoaded({required this.posts});
}

class PopularPostsError extends PopularPostsState {
  final String message;
  const PopularPostsError({required this.message});
}

class PopularPostsEmpty extends PopularPostsState {
  const PopularPostsEmpty();
}

extension PopularPostsStateX on PopularPostsState {
  T when<T>({
    required T Function() initial,
    required T Function() loading,
    required T Function(List<CommunityPostEntity> posts) loaded,
    required T Function(String message) error,
    required T Function() empty,
  }) {
    return switch (this) {
      PopularPostsInitial() => initial(),
      PopularPostsLoading() => loading(),
      PopularPostsLoaded(:final posts) => loaded(posts),
      PopularPostsError(:final message) => error(message),
      PopularPostsEmpty() => empty(),
    };
  }
}

/// 홈 화면 인기 게시글 Provider
@riverpod
class PopularPostsNotifier extends _$PopularPostsNotifier {
  @override
  PopularPostsState build() {
    loadPosts();
    return const PopularPostsInitial();
  }

  /// 인기 게시글 로드 (좋아요 수 기준 상위 3개)
  Future<void> loadPosts() async {
    state = const PopularPostsLoading();

    try {
      final dio = ref.read(dioProvider);
      final dataSource = CommunityDataSourceImpl(dio);

      // 최근 게시글 30개 가져오기
      final response = await dataSource.fetchPosts(size: 30);
      final posts = CommunityPostMapper.toEntityList(response);

      if (posts.isEmpty) {
        state = const PopularPostsEmpty();
        return;
      }

      // 좋아요 수 기준 정렬 후 상위 3개 선택
      final sortedPosts = List<CommunityPostEntity>.from(posts)
        ..sort((a, b) => b.likeCount.compareTo(a.likeCount));

      final topPosts = sortedPosts.take(3).toList();

      state = PopularPostsLoaded(posts: topPosts);
    } catch (e) {
      state = PopularPostsError(message: e.toString());
    }
  }

  /// 새로고침
  Future<void> refresh() async {
    await loadPosts();
  }
}
