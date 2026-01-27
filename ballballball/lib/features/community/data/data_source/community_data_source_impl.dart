import 'package:dio/dio.dart';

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
  final Dio _dio;

  const CommunityDataSourceImpl(this._dio);

  @override
  Future<CommunityPostListDto> fetchPosts({
    String? category,
    String sort = 'new',
    String? cursor,
    int size = 20,
  }) async {
    final query = <String, dynamic>{
      if (category != null && category.isNotEmpty) 'category': category,
      'sort': sort,
      if (cursor != null && cursor.isNotEmpty) 'cursor': cursor,
      'size': size,
    };
    final response = await _dio.get(
      '/api/v1/community/posts',
      queryParameters: query,
    );
    final data = _extractData(response.data);
    return CommunityPostListDto.fromJson(data);
  }

  @override
  Future<CommunityPostDto> fetchPostDetail(int postId) async {
    final response = await _dio.get('/api/v1/community/posts/$postId');
    final data = _extractData(response.data);
    return CommunityPostDto.fromJson(data);
  }

  @override
  Future<CommunityPostDto> createPost(
      CommunityPostCreateRequestDto post,
      ) async {
    final formData = FormData.fromMap({
      'title': post.title,
      'content': post.content,
      'category': post.category,
    });

    for (final imagePath in post.images) {
      if (imagePath.startsWith('http')) {
        continue;
      }
      formData.files.add(MapEntry(
        'images',
        await MultipartFile.fromFile(imagePath),
      ));
    }

    final response = await _dio.post(
      '/api/v1/community/posts',
      data: formData,
    );
    final data = _extractData(response.data);
    return CommunityPostDto.fromJson(data);
  }

  @override
  Future<CommunityPostDto> updatePost(
      int postId,
      CommunityPostUpdateRequestDto post,
      ) async {
    final formData = FormData.fromMap({
      if (post.title != null) 'title': post.title,
      if (post.content != null) 'content': post.content,
      if (post.category != null) 'category': post.category,
    });

    if (post.images != null) {
      for (final imagePath in post.images!) {
        if (imagePath.startsWith('http')) {
          continue;
        }
        formData.files.add(MapEntry(
          'images',
          await MultipartFile.fromFile(imagePath),
        ));
      }
    }

    final response = await _dio.patch(
      '/api/v1/community/posts/$postId',
      data: formData,
    );
    final data = _extractData(response.data);
    return CommunityPostDto.fromJson(data);
  }

  @override
  Future<void> deletePost(int postId) async {
    await _dio.delete('/api/v1/community/posts/$postId');
  }

  @override
  Future<CommunityReactionDto> toggleReaction(
      int postId,
      CommunityReactionRequestDto request,
      ) async {
    final response = await _dio.post(
      '/api/v1/community/posts/$postId/reactions',
      data: request.toJson(),
    );
    final data = _extractData(response.data);
    return CommunityReactionDto.fromJson(data);
  }

  @override
  Future<CommunityCommentListDto> fetchComments(
      int postId, {
        String? cursor,
        int size = 20,
      }) async {
    final query = <String, dynamic>{
      if (cursor != null && cursor.isNotEmpty) 'cursor': cursor,
      'size': size,
    };
    final response = await _dio.get(
      '/api/v1/community/posts/$postId/comments',
      queryParameters: query,
    );
    final data = _extractData(response.data);
    return CommunityCommentListDto.fromJson(data);
  }

  @override
  Future<CommunityCommentDto> createComment(
      int postId,
      CommunityCommentCreateRequestDto comment,
      ) async {
    final response = await _dio.post(
      '/api/v1/community/posts/$postId/comments',
      data: comment.toJson(),
    );
    final data = _extractData(response.data);
    return CommunityCommentDto.fromJson(data);
  }

  @override
  Future<CommunityCommentDto> updateComment(
      int commentId,
      CommunityCommentUpdateRequestDto comment,
      ) async {
    final response = await _dio.patch(
      '/api/v1/community/comments/$commentId',
      data: comment.toJson(),
    );
    final data = _extractData(response.data);
    return CommunityCommentDto.fromJson(data);
  }

  @override
  Future<void> deleteComment(int commentId) async {
    await _dio.delete('/api/v1/community/comments/$commentId');
  }

  Map<String, dynamic> _extractData(dynamic responseData) {
    if (responseData is Map<String, dynamic>) {
      final data = responseData['data'];
      if (data is Map<String, dynamic>) {
        return data;
      }
      return responseData;
    }
    throw StateError('Unexpected response format.');
  }
}
