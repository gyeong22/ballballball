import '../dto/comment/request/community_comment_create_request_dto.dart';
import '../dto/comment/request/community_comment_update_request_dto.dart';
import '../dto/comment/response/community_comment_dto.dart';
import '../dto/comment/response/community_comment_list_dto.dart';
import '../dto/post/request/community_post_create_request_dto.dart';
import '../dto/post/request/community_post_update_request_dto.dart';
import '../dto/post/response/community_post_dto.dart';
import '../dto/post/response/community_post_list_dto.dart';
import '../dto/reaction/request/community_reaction_request_dto.dart';
import '../dto/reaction/response/community_reaction_dto.dart';

abstract interface class CommunityDataSource {
  Future<CommunityPostListDto> fetchPosts({
    int? categoryId,
    String sort = 'LATEST',
    int? cursor,
    int size = 30,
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
        int? cursor,
        int size = 50,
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

  Future<CommunityCommentDto> toggleCommentLike(int commentId);
}
