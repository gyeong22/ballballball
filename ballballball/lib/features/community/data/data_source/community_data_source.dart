import '../dto/comment/community_comment_create_request_dto.dart';
import '../dto/comment/community_comment_dto.dart';
import '../dto/comment/community_comment_list_dto.dart';
import '../dto/comment/community_comment_update_request_dto.dart';
import '../dto/post/community_post_create_request_dto.dart';
import '../dto/post/community_post_dto.dart';
import '../dto/post/community_post_list_dto.dart';
import '../dto/post/community_post_update_request_dto.dart';
import '../dto/reaction/community_reaction_dto.dart';
import '../dto/reaction/community_reaction_request_dto.dart';

abstract interface class CommunityDataSource {
  Future<CommunityPostListDto> fetchPosts({
    String? category,
    String sort = 'new',
    String? cursor,
    int size = 20,
  });

  Future<CommunityPostDto> fetchPostDetail(int postId);

  Future<CommunityPostDto> createPost(CommunityPostCreateRequestDto post);

  Future<CommunityPostDto> updatePost(
      int postId,
      CommunityPostUpdateRequestDto post,
      );

  Future<void> deletePost(int postId);

  Future<CommunityReactionDto> toggleReaction(
      int postId,
      CommunityReactionRequestDto request,
      );

  Future<CommunityCommentListDto> fetchComments(
      int postId, {
        String? cursor,
        int size = 20,
      });

  Future<CommunityCommentDto> createComment(
      int postId,
      CommunityCommentCreateRequestDto comment,
      );

  Future<CommunityCommentDto> updateComment(
      int commentId,
      CommunityCommentUpdateRequestDto comment,
      );

  Future<void> deleteComment(int commentId);
}
