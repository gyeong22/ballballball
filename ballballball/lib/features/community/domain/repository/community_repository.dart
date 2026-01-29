import '../entity/community_comment_create_entity.dart';
import '../entity/community_comment_entity.dart';
import '../entity/community_comment_list_entity.dart';
import '../entity/community_comment_update_entity.dart';
import '../entity/community_post_create_entity.dart';
import '../entity/community_post_entity.dart';
import '../entity/community_post_list_entity.dart';
import '../entity/community_post_update_entity.dart';
import '../entity/community_reaction_entity.dart';

abstract interface class CommunityRepository {
  Future<CommunityPostListEntity> fetchPosts({
    String? category,
    String sort = 'new',
    String? cursor,
    int size = 20,
  });

  Future<CommunityPostEntity> fetchPostDetail(int postId);

  Future<CommunityPostEntity> createPost(CommunityPostCreateEntity post);

  Future<CommunityPostEntity> updatePost(
      int postId,
      CommunityPostUpdateEntity post,
      );

  Future<void> deletePost(int postId);

  Future<CommunityReactionEntity> toggleReaction(
      int postId,
      String type,
      );

  Future<CommunityCommentListEntity> fetchComments(
      int postId, {
        String? cursor,
        int size = 20,
      });

  Future<CommunityCommentEntity> createComment(
      int postId,
      CommunityCommentCreateEntity comment,
      );

  Future<CommunityCommentEntity> updateComment(
      int commentId,
      CommunityCommentUpdateEntity comment,
      );

  Future<void> deleteComment(int commentId);
}
