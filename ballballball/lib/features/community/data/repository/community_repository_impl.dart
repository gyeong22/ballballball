import '../../domain/entity/community_comment_create_entity.dart';
import '../../domain/entity/community_comment_entity.dart';
import '../../domain/entity/community_comment_list_entity.dart';
import '../../domain/entity/community_comment_update_entity.dart';
import '../../domain/entity/community_post_create_entity.dart';
import '../../domain/entity/community_post_entity.dart';
import '../../domain/entity/community_post_list_entity.dart';
import '../../domain/entity/community_post_update_entity.dart';
import '../../domain/entity/community_reaction_entity.dart';
import '../../domain/repository/community_repository.dart';
import '../data_source/community_data_source.dart';
import '../mapper/community_comment_mapper.dart';
import '../mapper/community_post_mapper.dart';
import '../mapper/community_reaction_mapper.dart';

class CommunityRepositoryImpl implements CommunityRepository {
  final CommunityDataSource _dataSource;

  const CommunityRepositoryImpl(this._dataSource);

  @override
  Future<CommunityPostListEntity> fetchPosts({
    int? categoryId,
    String sort = 'LATEST',
    int? cursor,
    int size = 30,
  }) async {
    final dto = await _dataSource.fetchPosts(
      categoryId: categoryId,
      sort: sort,
      cursor: cursor,
      size: size,
    );
    return CommunityPostMapper.toListEntity(dto);
  }

  @override
  Future<CommunityPostEntity> fetchPostDetail(int postId) async {
    final dto = await _dataSource.fetchPostDetail(postId);
    return CommunityPostMapper.toEntity(dto);
  }

  @override
  Future<CommunityPostEntity> createPost(CommunityPostCreateEntity post) async {
    final dto = await _dataSource.createPost(
      CommunityPostMapper.toCreateDto(post),
    );
    return CommunityPostMapper.toEntity(dto);
  }

  @override
  Future<CommunityPostEntity> updatePost(
      int postId,
      CommunityPostUpdateEntity post,
      ) async {
    final dto = await _dataSource.updatePost(
      postId,
      CommunityPostMapper.toUpdateDto(post),
    );
    return CommunityPostMapper.toEntity(dto);
  }

  @override
  Future<void> deletePost(int postId) {
    return _dataSource.deletePost(postId);
  }

  @override
  Future<CommunityReactionEntity> toggleReaction(
      int postId,
      String type,
      ) async {
    final dto = await _dataSource.toggleReaction(
      postId,
      CommunityReactionMapper.toRequestDto(type),
    );
    return CommunityReactionMapper.toEntity(dto);
  }

  @override
  Future<CommunityCommentListEntity> fetchComments(
      int postId, {
        int? cursor,
        int size = 50,
      }) async {
    final dto = await _dataSource.fetchComments(
      postId,
      cursor: cursor,
      size: size,
    );
    return CommunityCommentMapper.toListEntity(dto);
  }

  @override
  Future<CommunityCommentEntity> createComment(
      int postId,
      CommunityCommentCreateEntity comment,
      ) async {
    final dto = await _dataSource.createComment(
      postId,
      CommunityCommentMapper.toCreateDto(comment),
    );
    return CommunityCommentMapper.toEntity(dto);
  }

  @override
  Future<CommunityCommentEntity> updateComment(
      int commentId,
      CommunityCommentUpdateEntity comment,
      ) async {
    final dto = await _dataSource.updateComment(
      commentId,
      CommunityCommentMapper.toUpdateDto(comment),
    );
    return CommunityCommentMapper.toEntity(dto);
  }

  @override
  Future<void> deleteComment(int commentId) {
    return _dataSource.deleteComment(commentId);
  }

  @override
  Future<CommunityCommentEntity> toggleCommentLike(int commentId) async {
    final dto = await _dataSource.toggleCommentLike(commentId);
    return CommunityCommentMapper.toEntity(dto);
  }

}
