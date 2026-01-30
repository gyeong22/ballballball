import '../dto/comment/request/community_comment_create_request_dto.dart';
import '../dto/comment/request/community_comment_update_request_dto.dart';
import '../dto/comment/response/community_comment_dto.dart';
import '../dto/comment/response/community_comment_list_dto.dart';
import '../dto/post/common/community_post_category_dto.dart';
import '../dto/post/common/community_post_stats_dto.dart';
import '../dto/post/request/community_post_create_request_dto.dart';
import '../dto/post/request/community_post_update_request_dto.dart';
import '../dto/post/response/community_post_dto.dart';
import '../dto/post/response/community_post_list_dto.dart';
import '../dto/post/response/community_post_list_item_dto.dart';
import '../dto/post/response/community_post_media_dto.dart';
import '../dto/reaction/request/community_reaction_request_dto.dart';
import '../dto/reaction/response/community_reaction_dto.dart';
import '../dto/user/community_user_dto.dart';
import 'community_data_source.dart';

class MockCommunityDataSource implements CommunityDataSource {
  final List<CommunityPostDto> _posts = [];
  final Map<int, List<CommunityCommentDto>> _comments = {};
  final Set<int> _deletedPosts = {};
  final Set<int> _likedComments = {}; // 현재 사용자가 좋아요한 댓글 ID
  final int _currentUserId = 999;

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
    int? categoryId,
    String sort = 'LATEST',
    int? cursor,
    int size = 30,
  }) async {
    final filtered = _filterPosts(categoryId);
    final sorted = _sortPosts(filtered, sort);
    final slice = _sliceByCursor(sorted, cursor, size);
    final hasNext = slice.length + _startIndex(sorted, cursor) < sorted.length;
    final nextCursor = hasNext ? slice.last.postId : null;

    // Convert to list items
    final items = slice.map((post) => CommunityPostListItemDto(
      postId: post.postId,
      category: post.category,
      title: post.title,
      preview: _getPreview(post.content),
      author: post.author,
      thumbnailUrl: post.media.isNotEmpty ? post.media.first.url : null,
      stats: post.stats,
      createdAt: post.createdAt,
      updatedAt: post.updatedAt,
    )).toList();

    return CommunityPostListDto(
      items: items,
      nextCursor: nextCursor,
      hasNext: hasNext,
    );
  }

  String _getPreview(String content) {
    if (content.length <= 100) return content;
    return '${content.substring(0, 100)}...';
  }

  @override
  Future<CommunityPostDto> fetchPostDetail(int postId) async {
    final post = _findPost(postId);
    final updated = _copyPost(
      post,
      stats: CommunityPostStatsDto(
        viewCount: post.stats.viewCount + 1,
        likeCount: post.stats.likeCount,
        commentCount: post.stats.commentCount,
      ),
    );
    _replacePost(updated);
    return updated;
  }

  @override
  Future<CommunityPostDto> createPost(
      CommunityPostCreateRequestDto post,
      ) async {
    final newId = (_posts.map((item) => item.postId).fold<int>(
      0,
          (prev, current) => current > prev ? current : prev,
    )) +
        1;
    final now = _nowString();
    final created = CommunityPostDto(
      postId: newId,
      author: _userForId(_currentUserId),
      category: CommunityPostCategoryDto(
        id: post.categoryId,
        name: _getCategoryName(post.categoryId),
      ),
      title: post.title,
      content: post.content,
      media: _buildMedia(post.images ?? const []),
      status: 'ACTIVE',
      stats: const CommunityPostStatsDto(
        viewCount: 0,
        likeCount: 0,
        commentCount: 0,
      ),
      myReaction: null,
      createdAt: now,
      updatedAt: now,
    );
    _posts.insert(0, created);
    return created;
  }

  String _getCategoryName(int categoryId) {
    switch (categoryId) {
      case 1:
        return '자유';
      case 2:
        return '잡담';
      case 3:
        return '공지';
      case 4:
        return '정보';
      case 5:
        return '팁';
      default:
        return '자유';
    }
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
      category: post.categoryId != null
          ? CommunityPostCategoryDto(
              id: post.categoryId!,
              name: _getCategoryName(post.categoryId!),
            )
          : target.category,
      media: post.images != null ? _buildMedia(post.images!) : target.media,
      updatedAt: _nowString(),
    );
    _replacePost(updated);
    return updated;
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
    var likeCount = post.stats.likeCount;

    if (current == request.type) {
      // Same reaction - toggle off
      nextReaction = null;
      if (current == 'LIKE') {
        likeCount = _decrement(likeCount);
      }
    } else {
      // Different reaction - switch
      if (current == 'LIKE') {
        likeCount = _decrement(likeCount);
      }
      nextReaction = request.type;
      if (nextReaction == 'LIKE') {
        likeCount += 1;
      }
    }

    final updated = _copyPost(
      post,
      myReaction: nextReaction,
      stats: CommunityPostStatsDto(
        viewCount: post.stats.viewCount,
        likeCount: likeCount,
        commentCount: post.stats.commentCount,
      ),
    );
    _replacePost(updated);

    return CommunityReactionDto(
      postId: postId,
      myReaction: nextReaction,
      stats: updated.stats,
    );
  }

  @override
  Future<CommunityCommentListDto> fetchComments(
      int postId, {
        int? cursor,
        int size = 50,
      }) async {
    _findPost(postId);
    final list = List<CommunityCommentDto>.from(_comments[postId] ?? const []);
    list.sort((a, b) => b.commentId.compareTo(a.commentId));
    final slice = _sliceComments(list, cursor, size);
    final hasNextValue = slice.length + _startCommentIndex(list, cursor) < list.length;
    final nextCursorValue = hasNextValue ? slice.last.commentId : null;
    return CommunityCommentListDto(
      items: slice,
      nextCursor: nextCursorValue,
      hasNext: hasNextValue,
    );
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
      commentId: newId,
      postId: postId,
      author: _userForId(_currentUserId),
      content: comment.content,
      status: 'ACTIVE',
      likeCount: 0,
      isLiked: false,
      createdAt: now,
      updatedAt: now,
    );
    list.insert(0, created);
    _updateCommentCount(postId, list.length);
    return created;
  }

  @override
  Future<CommunityCommentDto> updateComment(
      int commentId,
      CommunityCommentUpdateRequestDto comment,
      ) async {
    final target = _findComment(commentId);
    final now = _nowString();
    final updated = CommunityCommentDto(
      commentId: target.commentId,
      postId: target.postId,
      author: target.author,
      content: comment.content,
      status: target.status,
      likeCount: target.likeCount,
      isLiked: target.isLiked,
      createdAt: target.createdAt,
      updatedAt: now,
    );
    _replaceComment(updated);
    return updated;
  }

  @override
  Future<void> deleteComment(int commentId) async {
    final target = _findComment(commentId);
    final list = _comments[target.postId] ?? [];
    list.removeWhere((item) => item.commentId == commentId);
    _updateCommentCount(target.postId, list.length);
  }

  @override
  Future<CommunityCommentDto> toggleCommentLike(int commentId) async {
    final target = _findComment(commentId);
    final isCurrentlyLiked = _likedComments.contains(commentId);

    int newLikeCount;
    bool newIsLiked;

    if (isCurrentlyLiked) {
      _likedComments.remove(commentId);
      newLikeCount = target.likeCount > 0 ? target.likeCount - 1 : 0;
      newIsLiked = false;
    } else {
      _likedComments.add(commentId);
      newLikeCount = target.likeCount + 1;
      newIsLiked = true;
    }

    final updated = CommunityCommentDto(
      commentId: target.commentId,
      postId: target.postId,
      author: target.author,
      content: target.content,
      status: target.status,
      likeCount: newLikeCount,
      isLiked: newIsLiked,
      createdAt: target.createdAt,
      updatedAt: target.updatedAt,
    );
    _replaceComment(updated);
    return updated;
  }

  List<CommunityPostDto> _filterPosts(int? categoryId) {
    final alivePosts = _posts.where((item) => !_deletedPosts.contains(item.postId));
    if (categoryId == null) {
      return List<CommunityPostDto>.from(alivePosts);
    }
    return alivePosts.where((item) => item.category.id == categoryId).toList();
  }

  List<CommunityPostDto> _sortPosts(List<CommunityPostDto> posts, String sort) {
    final sorted = List<CommunityPostDto>.from(posts);
    if (sort == 'HOT') {
      sorted.sort((a, b) => b.stats.likeCount.compareTo(a.stats.likeCount));
      return sorted;
    }
    // LATEST (default)
    sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted;
  }

  List<CommunityPostDto> _sliceByCursor(
      List<CommunityPostDto> posts,
      int? cursor,
      int size,
      ) {
    final start = _startIndex(posts, cursor);
    return posts.skip(start).take(size).toList();
  }

  int _startIndex(List<CommunityPostDto> posts, int? cursor) {
    if (cursor == null) {
      return 0;
    }
    final index = posts.indexWhere((item) => item.postId == cursor);
    return index == -1 ? 0 : index + 1;
  }

  List<CommunityCommentDto> _sliceComments(
      List<CommunityCommentDto> comments,
      int? cursor,
      int size,
      ) {
    final start = _startCommentIndex(comments, cursor);
    return comments.skip(start).take(size).toList();
  }

  int _startCommentIndex(List<CommunityCommentDto> comments, int? cursor) {
    if (cursor == null) {
      return 0;
    }
    final index = comments.indexWhere((item) => item.commentId == cursor);
    return index == -1 ? 0 : index + 1;
  }

  CommunityPostDto _findPost(int postId) {
    if (_deletedPosts.contains(postId)) {
      throw StateError('Post not found: $postId');
    }
    return _posts.firstWhere(
          (item) => item.postId == postId,
      orElse: () => throw StateError('Post not found: $postId'),
    );
  }

  void _replacePost(CommunityPostDto post) {
    if (_deletedPosts.contains(post.postId)) {
      throw StateError('Post not found: ${post.postId}');
    }
    final index = _posts.indexWhere((item) => item.postId == post.postId);
    if (index == -1) {
      throw StateError('Post not found: ${post.postId}');
    }
    _posts[index] = post;
  }

  CommunityCommentDto _findComment(int commentId) {
    for (final entry in _comments.entries) {
      final match = entry.value.where((item) => item.commentId == commentId);
      if (match.isNotEmpty) {
        return match.first;
      }
    }
    throw StateError('Comment not found: $commentId');
  }

  void _replaceComment(CommunityCommentDto comment) {
    final list = _comments[comment.postId];
    if (list == null) {
      throw StateError('Comment not found: ${comment.commentId}');
    }
    final index = list.indexWhere((item) => item.commentId == comment.commentId);
    if (index == -1) {
      throw StateError('Comment not found: ${comment.commentId}');
    }
    list[index] = comment;
  }

  int _nextCommentId() {
    var maxId = 0;
    for (final list in _comments.values) {
      for (final comment in list) {
        if (comment.commentId > maxId) {
          maxId = comment.commentId;
        }
      }
    }
    return maxId + 1;
  }

  void _updateCommentCount(int postId, int count) {
    final post = _findPost(postId);
    _replacePost(_copyPost(
      post,
      stats: CommunityPostStatsDto(
        viewCount: post.stats.viewCount,
        likeCount: post.stats.likeCount,
        commentCount: count,
      ),
    ));
  }

  CommunityPostDto _copyPost(
      CommunityPostDto post, {
        int? postId,
        CommunityUserDto? author,
        CommunityPostCategoryDto? category,
        String? title,
        String? content,
        List<CommunityPostMediaDto>? media,
        String? status,
        CommunityPostStatsDto? stats,
        String? myReaction,
        String? createdAt,
        String? updatedAt,
      }) {
    return CommunityPostDto(
      postId: postId ?? post.postId,
      author: author ?? post.author,
      category: category ?? post.category,
      title: title ?? post.title,
      content: content ?? post.content,
      media: media ?? post.media,
      status: status ?? post.status,
      stats: stats ?? post.stats,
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

  void _seed() {
    if (_posts.isNotEmpty) {
      return;
    }
    final now = DateTime.now().toUtc();

    final post101 = _seedPost(
      postId: 101,
      authorId: 2,
      categoryId: 1,
      title: 'First game recap',
      content: 'Great atmosphere.\nThe energy was unreal.\nWould love to go again!',
      createdAt: now.subtract(const Duration(hours: 2)),
      likeCount: 12,
      commentCount: 4,
    );
    final post102 = _seedPost(
      postId: 102,
      authorId: 3,
      categoryId: 2,
      title: '방금 내가 본게 현실일까',
      content: '분명 노아웃 만루였는데 여기서 연속 삼진이라고? \n내가 야구를 해도 저거 보단 나을것같은데 이게 실화일까 싶고, 눈물이 나고 이런식으로 하면서 억대연봉을 받아가는게 맞는걸까 감독은 뭐하고 코치는 뭐하는걸까스프링캠프때 놀았니',
      createdAt: now.subtract(const Duration(hours: 6)),
      likeCount: 6,
      commentCount: 3,
      images: const [
        'https://images.unsplash.com/photo-1504450758481-7338eba7524a?auto=format&fit=crop&w=800&q=80'
      ],
    );
    final post103 = _seedPost(
      postId: 103,
      authorId: _currentUserId,
      categoryId: 1,
      title: '유니폼 디자인 추천 부탁드려요',
      content: '홈/어웨이 조합 추천 좀 해주세요!\n깔끔하게 입고 싶은데 어떤 색상이 좋을까요?\n(내용 수정했습니다)',
      createdAt: now.subtract(const Duration(days: 1)),
      updatedAt: now.subtract(const Duration(hours: 5)),
      likeCount: 3,
      commentCount: 0,
    );
    final post104 = _seedPost(
      postId: 104,
      authorId: 2,
      categoryId: 4,
      title: 'Open practice schedule',
      content: 'Is there an open practice this week?\nI want to take photos.\nIf you know, please share.',
      createdAt: now.subtract(const Duration(days: 2)),
      likeCount: 2,
      commentCount: 1,
    );
    final post105 = _seedPost(
      postId: 105,
      authorId: 3,
      categoryId: 5,
      title: 'Away game cheering tips',
      content: 'Any checklist for a first away trip?\nI have my ticket ready.\nWhat else should I bring?',
      createdAt: now.subtract(const Duration(days: 3)),
      likeCount: 9,
      commentCount: 3,
    );

    _posts.addAll([post101, post102, post103, post104, post105]);

    _comments[101] = [
      _seedComment(
        commentId: 201,
        postId: 101,
        authorId: 3,
        content: 'I was there too. The vibe was great.',
        likeCount: 8,
      ),
      _seedComment(
        commentId: 202,
        postId: 101,
        authorId: _currentUserId,
        content: 'Share some photos if you have any.',
        likeCount: 2,
      ),
      _seedComment(
        commentId: 208,
        postId: 101,
        authorId: 2,
        content: 'The pitching duel was intense.',
        likeCount: 15,
      ),
      _seedComment(
        commentId: 209,
        postId: 101,
        authorId: _currentUserId,
        content: 'I want to go again next weekend.',
        likeCount: 5,
      ),
    ];

    _comments[102] = [
      _seedComment(
        commentId: 203,
        postId: 102,
        authorId: 2,
        content: 'The defensive spark changed everything.',
        likeCount: 12,
      ),
      _seedComment(
        commentId: 210,
        postId: 102,
        authorId: 3,
        content: 'That was a tough inning to watch.',
        likeCount: 3,
      ),
      _seedComment(
        commentId: 211,
        postId: 102,
        authorId: _currentUserId,
        content: 'Momentum flipped so fast.',
        likeCount: 7,
      ),
    ];

    _comments[104] = [
      _seedComment(
        commentId: 204,
        postId: 104,
        authorId: 3,
        content: 'They usually post updates on the official IG.',
        likeCount: 4,
      ),
    ];

    _comments[105] = [
      _seedComment(
        commentId: 205,
        postId: 105,
        authorId: 2,
        content: 'Bring your cheering gear.',
        likeCount: 9,
      ),
      _seedComment(
        commentId: 206,
        postId: 105,
        authorId: _currentUserId,
        content: 'Check the weather before you go.',
        likeCount: 1,
      ),
      _seedComment(
        commentId: 207,
        postId: 105,
        authorId: 3,
        content: 'Review the seating map for the away section.',
        likeCount: 6,
      ),
    ];
  }

  CommunityPostDto _seedPost({
    required int postId,
    required int authorId,
    required int categoryId,
    required String title,
    required String content,
    required DateTime createdAt,
    DateTime? updatedAt,
    int viewCount = 0,
    int commentCount = 0,
    int likeCount = 0,
    List<String> images = const [],
  }) {
    final createdTimestamp = createdAt.toUtc().toIso8601String();
    final updatedTimestamp = updatedAt?.toUtc().toIso8601String() ?? createdTimestamp;
    return CommunityPostDto(
      postId: postId,
      author: _userForId(authorId),
      category: CommunityPostCategoryDto(
        id: categoryId,
        name: _getCategoryName(categoryId),
      ),
      title: title,
      content: content,
      media: _buildMedia(images),
      status: 'ACTIVE',
      stats: CommunityPostStatsDto(
        viewCount: viewCount,
        likeCount: likeCount,
        commentCount: commentCount,
      ),
      myReaction: null,
      createdAt: createdTimestamp,
      updatedAt: updatedTimestamp,
    );
  }

  CommunityCommentDto _seedComment({
    required int commentId,
    required int postId,
    required int authorId,
    required String content,
    int likeCount = 0,
  }) {
    final createdAt = DateTime.now()
        .toUtc()
        .subtract(Duration(minutes: commentId % 180))
        .toIso8601String();
    return CommunityCommentDto(
      commentId: commentId,
      postId: postId,
      author: _userForId(authorId),
      content: content,
      status: 'ACTIVE',
      likeCount: likeCount,
      isLiked: false,
      createdAt: createdAt,
      updatedAt: createdAt,
    );
  }

  List<CommunityPostMediaDto> _buildMedia(List<String> urls) {
    return urls.asMap().entries.map((entry) {
      return CommunityPostMediaDto(
        mediaId: entry.key + 1,
        type: 'IMAGE',
        url: entry.value,
      );
    }).toList();
  }

  CommunityUserDto _userForId(int userId) {
    switch (userId) {
      case 999:
        return const CommunityUserDto(
          userId: 999,
          nickname: '야구러버',
          profileImageUrl: 'https://picsum.photos/seed/user999/200',
        );
      case 1:
        return const CommunityUserDto(
          userId: 1,
          nickname: 'mandarin',
          profileImageUrl: 'https://picsum.photos/seed/user1/200',
        );
      case 2:
        return const CommunityUserDto(
          userId: 2,
          nickname: 'homefan',
          profileImageUrl: 'https://picsum.photos/seed/user2/200',
        );
      case 3:
        return const CommunityUserDto(
          userId: 3,
          nickname: 'balllover',
          profileImageUrl: 'https://picsum.photos/seed/user3/200',
        );
      default:
        return CommunityUserDto(
          userId: userId,
          nickname: 'user$userId',
          profileImageUrl: null,
        );
    }
  }
}
