import '../entity/community_comment_create_entity.dart';
import '../entity/community_comment_entity.dart';
import '../entity/community_comment_list_entity.dart';
import '../entity/community_comment_update_entity.dart';
import '../entity/community_post_create_entity.dart';
import '../entity/community_post_entity.dart';
import '../entity/community_post_list_entity.dart';
import '../entity/community_post_update_entity.dart';
import '../entity/community_reaction_entity.dart';
import '../repository/community_repository.dart';

class CommunityUseCase {
  final CommunityRepository _repository;

  const CommunityUseCase(this._repository);

  Future<CommunityPostListEntity> fetchPosts({
    int? categoryId,
    String sort = 'LATEST',
    int? cursor,
    int size = 30,
  }) {
    return _repository.fetchPosts(
      categoryId: categoryId,
      sort: sort,
      cursor: cursor,
      size: size,
    );
  }

  Future<CommunityPostEntity> fetchPostDetail(int postId) {
    return _repository.fetchPostDetail(postId);
  }

  Future<CommunityPostEntity> createPost(CommunityPostCreateEntity post) {
    return _repository.createPost(post);
  }

  Future<CommunityPostEntity> updatePost(
      int postId,
      CommunityPostUpdateEntity post,
      ) {
    return _repository.updatePost(postId, post);
  }

  Future<void> deletePost(int postId) {
    return _repository.deletePost(postId);
  }

  Future<CommunityReactionEntity> toggleReaction(
      int postId,
      String type,
      ) {
    return _repository.toggleReaction(postId, type);
  }

  Future<CommunityCommentListEntity> fetchComments(
      int postId, {
        int? cursor,
        int size = 50,
      }) {
    return _repository.fetchComments(
      postId,
      cursor: cursor,
      size: size,
    );
  }

  Future<CommunityCommentEntity> createComment(
      int postId,
      CommunityCommentCreateEntity comment,
      ) {
    return _repository.createComment(postId, comment);
  }

  Future<CommunityCommentEntity> updateComment(
      int commentId,
      CommunityCommentUpdateEntity comment,
      ) {
    return _repository.updateComment(commentId, comment);
  }

  Future<void> deleteComment(int commentId) {
    return _repository.deleteComment(commentId);
  }

  Future<CommunityCommentEntity> toggleCommentLike(int commentId) {
    return _repository.toggleCommentLike(commentId);
  }
}
