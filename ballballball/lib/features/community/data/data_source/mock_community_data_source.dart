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
import '../dto/user/community_user_dto.dart';
import 'community_data_source.dart';

class MockCommunityDataSource implements CommunityDataSource {
  final List<CommunityPostDto> _posts = [];
  final Map<int, List<CommunityCommentDto>> _comments = {};
  final Set<int> _deletedPosts = {};
  final CommunityUserDto _currentUser = const CommunityUserDto(
    id: 1,
    nickname: '야구러버',
    profileImageUrl: null,
  );

  static const List<String> mockImageUrls = [
    'https://picsum.photos/400/300',
    'https://picsum.photos/300/400',
    'https://picsum.photos/350/350',
    'https://picsum.photos/500/300',
    'https://picsum.photos/300/500',
  ];

  static String getRandomMockImageUrl() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final index = timestamp % mockImageUrls.length;
    return '${mockImageUrls[index]}?random=$timestamp';
  }

  MockCommunityDataSource() {
    _seed();
  }

  @override
  Future<CommunityPostListDto> fetchPosts({
    String? category,
    String sort = 'new',
    String? cursor,
    int size = 20,
  }) async {
    final filtered = _filterPosts(category);
    final sorted = _sortPosts(filtered, sort);
    final slice = _sliceByCursor(sorted, cursor, size);
    final hasMore = slice.length + _startIndex(sorted, cursor) < sorted.length;
    final nextCursor = hasMore ? slice.last.id.toString() : null;
    final dto = CommunityPostListDto(
      items: slice,
      nextCursor: nextCursor,
      hasMore: hasMore,
    );
    return _decodePostList(dto);
  }

  @override
  Future<CommunityPostDto> fetchPostDetail(int postId) async {
    final post = _findPost(postId);
    final updated = _copyPost(
      post,
      viewCount: post.viewCount + 1,
    );
    _replacePost(updated);
    return _decodePost(updated);
  }

  @override
  Future<CommunityPostDto> createPost(
      CommunityPostCreateRequestDto post,
      ) async {
    final newId = (_posts.map((item) => item.id).fold<int>(
      0,
          (prev, current) => current > prev ? current : prev,
    )) +
        1;
    final now = _nowString();
    final created = CommunityPostDto(
      id: newId,
      title: post.title,
      content: post.content,
      category: post.category,
      images: post.images,
      author: _currentUser,
      viewCount: 0,
      commentCount: 0,
      likeCount: 0,
      dislikeCount: 0,
      myReaction: null,
      createdAt: now,
      updatedAt: now,
    );
    _posts.insert(0, created);
    return _decodePost(created);
  }

  @override
  Future<CommunityPostDto> updatePost(
      int postId,
      CommunityPostUpdateRequestDto post,
      ) async {
    final target = _findPost(postId);
    final updated = _copyPost(
      target,
      title: post.title ?? target.title,
      content: post.content ?? target.content,
      category: post.category ?? target.category,
      images: post.images ?? target.images,
      updatedAt: _nowString(),
    );
    _replacePost(updated);
    return _decodePost(updated);
  }

  @override
  Future<void> deletePost(int postId) async {
    _findPost(postId);
    _deletedPosts.add(postId);
  }

  @override
  Future<CommunityReactionDto> toggleReaction(
      int postId,
      CommunityReactionRequestDto request,
      ) async {
    final post = _findPost(postId);
    final current = post.myReaction;
    String? nextReaction;
    var likeCount = post.likeCount;
    var dislikeCount = post.dislikeCount;

    if (current == request.type) {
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
      nextReaction = request.type;
      if (nextReaction == 'LIKE') {
        likeCount += 1;
      } else if (nextReaction == 'DISLIKE') {
        dislikeCount += 1;
      }
    }

    final updated = _copyPost(
      post,
      myReaction: nextReaction,
      likeCount: likeCount,
      dislikeCount: dislikeCount,
    );
    _replacePost(updated);
    final dto = CommunityReactionDto(
      reacted: nextReaction == request.type,
      reactionType: nextReaction,
      likeCount: likeCount,
      dislikeCount: dislikeCount,
    );
    return _decodeReaction(dto);
  }

  @override
  Future<CommunityCommentListDto> fetchComments(
      int postId, {
        String? cursor,
        int size = 20,
      }) async {
    _findPost(postId);
    final list = List<CommunityCommentDto>.from(_comments[postId] ?? const []);
    list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final slice = _sliceComments(list, cursor, size);
    final hasMore = slice.length + _startCommentIndex(list, cursor) < list.length;
    final nextCursor = hasMore ? slice.last.id.toString() : null;
    final dto = CommunityCommentListDto(
      items: slice,
      nextCursor: nextCursor,
      hasMore: hasMore,
    );
    return _decodeCommentList(dto);
  }

  @override
  Future<CommunityCommentDto> createComment(
      int postId,
      CommunityCommentCreateRequestDto comment,
      ) async {
    _findPost(postId);
    final list = _comments.putIfAbsent(postId, () => []);
    final newId = _nextCommentId();
    final now = _nowString();
    final created = CommunityCommentDto(
      id: newId,
      postId: postId,
      author: _currentUser,
      content: comment.content,
      likeCount: 0,
      isLiked: false,
      parentCommentId: comment.parentCommentId,
      createdAt: now,
      updatedAt: now,
    );
    list.insert(0, created);
    _updateCommentCount(postId, list.length);
    return _decodeComment(created);
  }

  @override
  Future<CommunityCommentDto> updateComment(
      int commentId,
      CommunityCommentUpdateRequestDto comment,
      ) async {
    final target = _findComment(commentId);
    final updated = CommunityCommentDto(
      id: target.id,
      postId: target.postId,
      author: target.author,
      content: comment.content,
      likeCount: target.likeCount,
      isLiked: target.isLiked,
      parentCommentId: target.parentCommentId,
      createdAt: target.createdAt,
      updatedAt: _nowString(),
    );
    _replaceComment(updated);
    return _decodeComment(updated);
  }

  @override
  Future<void> deleteComment(int commentId) async {
    final target = _findComment(commentId);
    final list = _comments[target.postId] ?? [];
    list.removeWhere((item) => item.id == commentId);
    _updateCommentCount(target.postId, list.length);
  }

  List<CommunityPostDto> _filterPosts(String? category) {
    final alivePosts = _posts.where((item) => !_deletedPosts.contains(item.id));
    if (category == null || category.isEmpty) {
      return List<CommunityPostDto>.from(alivePosts);
    }
    return alivePosts.where((item) => item.category == category).toList();
  }

  List<CommunityPostDto> _sortPosts(List<CommunityPostDto> posts, String sort) {
    final sorted = List<CommunityPostDto>.from(posts);
    if (sort == 'hot') {
      sorted.sort((a, b) => b.likeCount.compareTo(a.likeCount));
      return sorted;
    }
    sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted;
  }

  List<CommunityPostDto> _sliceByCursor(
      List<CommunityPostDto> posts,
      String? cursor,
      int size,
      ) {
    final start = _startIndex(posts, cursor);
    return posts.skip(start).take(size).toList();
  }

  int _startIndex(List<CommunityPostDto> posts, String? cursor) {
    if (cursor == null || cursor.isEmpty) {
      return 0;
    }
    final cursorId = int.tryParse(cursor);
    if (cursorId == null) {
      return 0;
    }
    final index = posts.indexWhere((item) => item.id == cursorId);
    return index == -1 ? 0 : index + 1;
  }

  List<CommunityCommentDto> _sliceComments(
      List<CommunityCommentDto> comments,
      String? cursor,
      int size,
      ) {
    final start = _startCommentIndex(comments, cursor);
    return comments.skip(start).take(size).toList();
  }

  int _startCommentIndex(List<CommunityCommentDto> comments, String? cursor) {
    if (cursor == null || cursor.isEmpty) {
      return 0;
    }
    final cursorId = int.tryParse(cursor);
    if (cursorId == null) {
      return 0;
    }
    final index = comments.indexWhere((item) => item.id == cursorId);
    return index == -1 ? 0 : index + 1;
  }

  CommunityPostDto _findPost(int postId) {
    if (_deletedPosts.contains(postId)) {
      throw StateError('Post not found: $postId');
    }
    return _posts.firstWhere(
          (item) => item.id == postId,
      orElse: () => throw StateError('Post not found: $postId'),
    );
  }

  void _replacePost(CommunityPostDto post) {
    if (_deletedPosts.contains(post.id)) {
      throw StateError('Post not found: ${post.id}');
    }
    final index = _posts.indexWhere((item) => item.id == post.id);
    if (index == -1) {
      throw StateError('Post not found: ${post.id}');
    }
    _posts[index] = post;
  }

  CommunityCommentDto _findComment(int commentId) {
    for (final entry in _comments.entries) {
      final match = entry.value.where((item) => item.id == commentId);
      if (match.isNotEmpty) {
        return match.first;
      }
    }
    throw StateError('Comment not found: $commentId');
  }

  void _replaceComment(CommunityCommentDto comment) {
    final list = _comments[comment.postId];
    if (list == null) {
      throw StateError('Comment not found: ${comment.id}');
    }
    final index = list.indexWhere((item) => item.id == comment.id);
    if (index == -1) {
      throw StateError('Comment not found: ${comment.id}');
    }
    list[index] = comment;
  }

  int _nextCommentId() {
    var maxId = 0;
    for (final list in _comments.values) {
      for (final comment in list) {
        if (comment.id > maxId) {
          maxId = comment.id;
        }
      }
    }
    return maxId + 1;
  }

  void _updateCommentCount(int postId, int count) {
    final post = _findPost(postId);
    _replacePost(_copyPost(post, commentCount: count));
  }

  CommunityPostDto _copyPost(
      CommunityPostDto post, {
        int? id,
        String? title,
        String? content,
        String? category,
        List<String>? images,
        CommunityUserDto? author,
        int? viewCount,
        int? commentCount,
        int? likeCount,
        int? dislikeCount,
        String? myReaction,
        String? createdAt,
        String? updatedAt,
      }) {
    return CommunityPostDto(
      id: id ?? post.id,
      title: title ?? post.title,
      content: content ?? post.content,
      category: category ?? post.category,
      images: images ?? post.images,
      author: author ?? post.author,
      viewCount: viewCount ?? post.viewCount,
      commentCount: commentCount ?? post.commentCount,
      likeCount: likeCount ?? post.likeCount,
      dislikeCount: dislikeCount ?? post.dislikeCount,
      myReaction: myReaction ?? post.myReaction,
      createdAt: createdAt ?? post.createdAt,
      updatedAt: updatedAt ?? post.updatedAt,
    );
  }

  String _nowString() {
    return DateTime.now().toUtc().toIso8601String();
  }

  int _decrement(int value) {
    return value > 0 ? value - 1 : 0;
  }

  Map<String, dynamic> _wrapData(Map<String, dynamic> data) {
    return {
      'success': true,
      'code': 'SUCCESS',
      'message': null,
      'data': data,
    };
  }

  Map<String, dynamic> _encodePost(CommunityPostDto post) {
    final json = post.toJson();
    json['author'] = post.author.toJson();
    return json;
  }

  Map<String, dynamic> _encodePostList(CommunityPostListDto dto) {
    return {
      'items': dto.items.map((item) => _encodePost(item)).toList(),
      'nextCursor': dto.nextCursor,
      'hasMore': dto.hasMore,
    };
  }

  Map<String, dynamic> _encodeComment(CommunityCommentDto comment) {
    final json = comment.toJson();
    json['author'] = comment.author.toJson();
    return json;
  }

  Map<String, dynamic> _encodeCommentList(CommunityCommentListDto dto) {
    return {
      'items': dto.items.map((item) => _encodeComment(item)).toList(),
      'nextCursor': dto.nextCursor,
      'hasMore': dto.hasMore,
    };
  }

  CommunityPostDto _decodePost(CommunityPostDto dto) {
    final response = _wrapData(_encodePost(dto));
    return CommunityPostDto.fromJson(
      response['data'] as Map<String, dynamic>? ?? const {},
    );
  }

  CommunityPostListDto _decodePostList(CommunityPostListDto dto) {
    final response = _wrapData(_encodePostList(dto));
    return CommunityPostListDto.fromJson(
      response['data'] as Map<String, dynamic>? ?? const {},
    );
  }

  CommunityCommentDto _decodeComment(CommunityCommentDto dto) {
    final response = _wrapData(_encodeComment(dto));
    return CommunityCommentDto.fromJson(
      response['data'] as Map<String, dynamic>? ?? const {},
    );
  }

  CommunityCommentListDto _decodeCommentList(CommunityCommentListDto dto) {
    final response = _wrapData(_encodeCommentList(dto));
    return CommunityCommentListDto.fromJson(
      response['data'] as Map<String, dynamic>? ?? const {},
    );
  }

  CommunityReactionDto _decodeReaction(CommunityReactionDto dto) {
    final response = _wrapData(dto.toJson());
    return CommunityReactionDto.fromJson(
      response['data'] as Map<String, dynamic>? ?? const {},
    );
  }

  void _seed() {
    if (_posts.isNotEmpty) {
      return;
    }
    final now = DateTime.now().toUtc();
    final users = [
      _currentUser,
      const CommunityUserDto(id: 2, nickname: 'BallFan', profileImageUrl: null),
      const CommunityUserDto(id: 3, nickname: '야구팬', profileImageUrl: null),
    ];

    final post101 = _seedPost(
      id: 101,
      title: 'First game recap',
      content: 'Great atmosphere.\nThe energy was unreal.\nWould love to go again!',
      category: 'free',
      author: users[1],
      createdAt: now.subtract(const Duration(hours: 2)),
      likeCount: 12,
      commentCount: 2,
    );
    final post102 = _copyPost(
      _seedPost(
        id: 102,
        title: '방금 내가 본게 현실일까',
        content: '분명 노아웃 만루였는데 여기서 연속 삼진이라고? \n내가 야구를 해도 저거 보단 나을것같은데 이게 실화일까 싶고, 눈물이 나고 이런식으로 하면서 억대연봉을 받아가는게 맞는걸까 감독은 뭐하고 코치는 뭐하는걸까스프링캠프때 놀았니',
        category: 'talk',
        author: users[2],
        createdAt: now.subtract(const Duration(hours: 6)),
        likeCount: 6,
        commentCount: 1,
      ),
      images: const [
        'https://images.unsplash.com/photo-1504450758481-7338eba7524a?auto=format&fit=crop&w=800&q=80'
      ],
    );
    final post103 = _copyPost(
      _seedPost(
        id: 103,
        title: '유니폼 디자인 추천 부탁드려요',
        content: '홈/어웨이 조합 추천 좀 해주세요!\n깔끔하게 입고 싶은데 어떤 색상이 좋을까요?\n(내용 수정했습니다)',
        category: 'free',
        author: users[0],
        createdAt: now.subtract(const Duration(days: 1)),
        likeCount: 3,
        commentCount: 0,
      ),
      updatedAt: now.subtract(const Duration(hours: 5)).toUtc().toIso8601String(),
    );
    final post104 = _seedPost(
      id: 104,
      title: 'Open practice schedule',
      content: 'Is there an open practice this week?\nI want to take photos.\nIf you know, please share.',
      category: 'info',
      author: users[1],
      createdAt: now.subtract(const Duration(days: 2)),
      likeCount: 2,
      commentCount: 1,
    );
    final post105 = _seedPost(
      id: 105,
      title: 'Away game cheering tips',
      content: 'Any checklist for a first away trip?\nI have my ticket ready.\nWhat else should I bring?',
      category: 'tip',
      author: users[2],
      createdAt: now.subtract(const Duration(days: 3)),
      likeCount: 9,
      commentCount: 3,
    );

    _posts.addAll([post101, post102, post103, post104, post105]);

    _comments[101] = [
      _seedComment(
        id: 201,
        postId: 101,
        content: 'I was there too. The vibe was great.',
        author: users[2],
        createdAt: now.subtract(const Duration(hours: 1, minutes: 10)),
        likeCount: 10,
      ),
      _seedComment(
        id: 202,
        postId: 101,
        content: 'Share some photos if you have any.',
        author: users[0],
        createdAt: now.subtract(const Duration(hours: 1)),
        likeCount: 5,
      ),
      _seedComment(
        id: 208,
        postId: 101,
        content: 'The pitching duel was intense.',
        author: users[1],
        createdAt: now.subtract(const Duration(minutes: 50)),
        likeCount: 2,
      ),
      _seedComment(
        id: 209,
        postId: 101,
        content: 'I want to go again next weekend.',
        author: users[0],
        createdAt: now.subtract(const Duration(minutes: 35)),
        likeCount: 7,
      ),
    ];

    _comments[102] = [
      _seedComment(
        id: 203,
        postId: 102,
        content: 'The defensive spark changed everything.',
        author: users[1],
        createdAt: now.subtract(const Duration(hours: 4)),
      ),
      _seedComment(
        id: 210,
        postId: 102,
        content: 'That was a tough inning to watch.',
        author: users[2],
        createdAt: now.subtract(const Duration(hours: 3, minutes: 20)),
        likeCount: 3,
      ),
      _seedComment(
        id: 211,
        postId: 102,
        content: 'Momentum flipped so fast.',
        author: users[0],
        createdAt: now.subtract(const Duration(hours: 3)),
        likeCount: 1,
      ),
    ];

    _comments[104] = [
      _seedComment(
        id: 204,
        postId: 104,
        content: 'They usually post updates on the official IG.',
        author: users[2],
        createdAt: now.subtract(const Duration(days: 1, hours: 3)),
      ),
    ];

    _comments[105] = [
      _seedComment(
        id: 205,
        postId: 105,
        content: 'Bring your cheering gear.',
        author: users[1],
        createdAt: now.subtract(const Duration(days: 2, hours: 5)),
      ),
      _seedComment(
        id: 206,
        postId: 105,
        content: 'Check the weather before you go.',
        author: users[0],
        createdAt: now.subtract(const Duration(days: 2, hours: 1)),
      ),
      _seedComment(
        id: 207,
        postId: 105,
        content: 'Review the seating map for the away section.',
        author: users[2],
        createdAt: now.subtract(const Duration(days: 1, hours: 12)),
      ),
    ];

    for (final entry in _comments.entries) {
      _updateCommentCount(entry.key, entry.value.length);
    }
  }

  CommunityPostDto _seedPost({
    required int id,
    required String title,
    required String content,
    required String category,
    required CommunityUserDto author,
    required DateTime createdAt,
    int viewCount = 0,
    int commentCount = 0,
    int likeCount = 0,
    int dislikeCount = 0,
  }) {
    final timestamp = createdAt.toUtc().toIso8601String();
    return CommunityPostDto(
      id: id,
      title: title,
      content: content,
      category: category,
      images: const [],
      author: author,
      viewCount: viewCount,
      commentCount: commentCount,
      likeCount: likeCount,
      dislikeCount: dislikeCount,
      myReaction: null,
      createdAt: timestamp,
      updatedAt: timestamp,
    );
  }

  CommunityCommentDto _seedComment({
    required int id,
    required int postId,
    required String content,
    required CommunityUserDto author,
    required DateTime createdAt,
    int? parentCommentId,
    int likeCount = 0,
    bool isLiked = false,
  }) {
    final timestamp = createdAt.toUtc().toIso8601String();
    return CommunityCommentDto(
      id: id,
      postId: postId,
      author: author,
      content: content,
      likeCount: likeCount,
      isLiked: isLiked,
      parentCommentId: parentCommentId,
      createdAt: timestamp,
      updatedAt: timestamp,
    );
  }
}
