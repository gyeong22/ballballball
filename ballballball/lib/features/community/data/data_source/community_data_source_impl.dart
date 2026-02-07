import 'package:dio/dio.dart';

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
import 'community_data_source.dart';

class CommunityDataSourceImpl implements CommunityDataSource {
  final Dio _dio;

  const CommunityDataSourceImpl(this._dio);

  @override
  Future<CommunityPostListDto> fetchPosts({
    int? categoryId,
    String sort = 'LATEST',
    int? cursor,
    int size = 30,
  }) async {
    final query = <String, dynamic>{
      if (categoryId != null) 'categoryId': categoryId,
      'sort': sort,
      if (cursor != null) 'cursor': cursor,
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
    return CommunityPostDto.fromJson(_normalizePostResponse(data));
  }

  @override
  Future<CommunityPostDto> createPost(
      CommunityPostCreateRequestDto post,
      ) async {
    final response = await _dio.post(
      '/api/v1/community/posts',
      data: post.toJson(),
    );
    final data = _extractData(response.data);
    return CommunityPostDto.fromJson(_normalizePostResponse(data));
  }

  @override
  Future<CommunityPostDto> updatePost(
      int postId,
      CommunityPostUpdateRequestDto post,
      ) async {
    final json = post.toJson()..removeWhere((key, value) => value == null);
    final response = await _dio.patch(
      '/api/v1/community/posts/$postId',
      data: json,
    );
    final data = _extractData(response.data);
    return CommunityPostDto.fromJson(_normalizePostResponse(data));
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
        int? cursor,
        int size = 50,
      }) async {
    final query = <String, dynamic>{
      if (cursor != null) 'cursor': cursor,
      'size': size,
    };
    final response = await _dio.get(
      '/api/v1/community/posts/$postId/comments',
      queryParameters: query,
    );
    final data = _extractData(response.data);
    print('[DEBUG] fetchComments response: $data'); // 디버그 로그
    // 서버에서 'comments' 필드를 사용하는 경우 'items'로 변환
    final normalized = Map<String, dynamic>.from(data);
    if (!normalized.containsKey('items') && normalized.containsKey('comments')) {
      normalized['items'] = normalized['comments'];
    }
    return CommunityCommentListDto.fromJson(normalized);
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
    print('[DEBUG] updateComment response: $data');
    return CommunityCommentDto.fromJson(data);
  }

  @override
  Future<void> deleteComment(int commentId) async {
    await _dio.delete('/api/v1/community/comments/$commentId');
  }

  @override
  Future<CommunityCommentDto> toggleCommentLike(int commentId) async {
    final response = await _dio.post(
      '/api/v1/community/comments/$commentId/likes',
    );
    final data = _extractData(response.data);
    // 토글 응답은 'liked' 필드를 사용하지만, DTO는 'likedByMe'를 기대함
    // 필드명 변환 처리
    final normalizedData = Map<String, dynamic>.from(data);
    if (normalizedData.containsKey('liked') && !normalizedData.containsKey('likedByMe')) {
      normalizedData['likedByMe'] = normalizedData['liked'];
    }
    return CommunityCommentDto.fromJson(normalizedData);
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

  Map<String, dynamic> _normalizePostResponse(Map<String, dynamic> data) {
    final normalized = Map<String, dynamic>.from(data);

    if (!normalized.containsKey('author') &&
        normalized['authorId'] is num) {
      final authorId = (normalized['authorId'] as num).toInt();
      normalized['author'] = {
        'userId': authorId,
        'nickname': '',
        'profileImageKey': null,
      };
    }

    if (!normalized.containsKey('media') && normalized['images'] is List) {
      final images = normalized['images'] as List;
      normalized['media'] = images
          .where((url) => url is String && url.isNotEmpty)
          .map((url) => {
                'mediaId': 0,
                'type': 'IMAGE',
                'url': url,
              })
          .toList();
    }

    return normalized;
  }
}
