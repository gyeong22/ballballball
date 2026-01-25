import '../dto/community_comment_create_request_dto.dart';
import '../dto/community_comment_dto.dart';
import '../dto/community_comment_list_dto.dart';
import '../dto/community_comment_update_request_dto.dart';
import '../dto/community_post_create_request_dto.dart';
import '../dto/community_post_dto.dart';
import '../dto/community_post_list_dto.dart';
import '../dto/community_post_update_request_dto.dart';
import '../dto/community_reaction_dto.dart';
import '../dto/community_reaction_request_dto.dart';
import 'community_data_source.dart';

class CommunityDataSourceImpl implements CommunityDataSource {
  const CommunityDataSourceImpl();

  @override
  Future<CommunityPostListDto> fetchPosts({
    String? category,
    String sort = 'new',
    String? cursor,
    int size = 20,
  }) async {
    // TODO: Wire REST client for /api/v1/community/posts
    throw UnimplementedError('Community posts fetch not wired yet.');
  }

  @override
  Future<CommunityPostDto> fetchPostDetail(int postId) async {
    // TODO: Wire REST client for /api/v1/community/posts/{postId}
    throw UnimplementedError('Community post detail not wired yet.');
  }

  @override
  Future<CommunityPostDto> createPost(
      CommunityPostCreateRequestDto post,
      ) async {
    // TODO: Wire REST client for /api/v1/community/posts
    throw UnimplementedError('Community post create not wired yet.');
  }

  @override
  Future<CommunityPostDto> updatePost(
      int postId,
      CommunityPostUpdateRequestDto post,
      ) async {
    // TODO: Wire REST client for /api/v1/community/posts/{postId}
    throw UnimplementedError('Community post update not wired yet.');
  }

  @override
  Future<void> deletePost(int postId) async {
    // TODO: Wire REST client for /api/v1/community/posts/{postId}
    throw UnimplementedError('Community post delete not wired yet.');
  }

  @override
  Future<CommunityReactionDto> toggleReaction(
      int postId,
      CommunityReactionRequestDto request,
      ) async {
    // TODO: Wire REST client for /api/v1/community/posts/{postId}/reactions
    throw UnimplementedError('Community reaction not wired yet.');
  }

  @override
  Future<CommunityCommentListDto> fetchComments(
      int postId, {
        String? cursor,
        int size = 20,
      }) async {
    // TODO: Wire REST client for /api/v1/community/posts/{postId}/comments
    throw UnimplementedError('Community comments fetch not wired yet.');
  }

  @override
  Future<CommunityCommentDto> createComment(
      int postId,
      CommunityCommentCreateRequestDto comment,
      ) async {
    // TODO: Wire REST client for /api/v1/community/posts/{postId}/comments
    throw UnimplementedError('Community comment create not wired yet.');
  }

  @override
  Future<CommunityCommentDto> updateComment(
      int commentId,
      CommunityCommentUpdateRequestDto comment,
      ) async {
    // TODO: Wire REST client for /api/v1/community/comments/{commentId}
    throw UnimplementedError('Community comment update not wired yet.');
  }

  @override
  Future<void> deleteComment(int commentId) async {
    // TODO: Wire REST client for /api/v1/community/comments/{commentId}
    throw UnimplementedError('Community comment delete not wired yet.');
  }
}
