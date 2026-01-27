import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../shared/widgets/buttons/outline_button.dart';
import '../../domain/entity/community_comment_entity.dart';
import '../../domain/entity/community_post_entity.dart';
import '../../domain/entity/community_reaction_entity.dart';
import '../widgets/community_reaction_row.dart';
import '../widgets/community_user_avatar.dart';
import '../community_create/community_create_screen.dart';
import '../community_list/community_list_provider.dart';
import 'community_detail_provider.dart';

class CommunityDetailScreen extends ConsumerStatefulWidget {
  final int postId;
  final CommunityPostEntity? initialPost;

  const CommunityDetailScreen({
    super.key,
    required this.postId,
    this.initialPost,
  });

  @override
  ConsumerState<CommunityDetailScreen> createState() =>
      _CommunityDetailScreenState();
}

const _currentUserNickname = 'V13을 기다리며';

class _CommunityDetailScreenState extends ConsumerState<CommunityDetailScreen> {
  late final TextEditingController _commentController;
  CommentSort _commentSort = CommentSort.latest;

  @override
  void initState() {
    super.initState();
    _commentController = TextEditingController();
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(communityDetailNotifierProvider(widget.postId));
    final listState = ref.watch(communityListNotifierProvider);
    final post = state.post ?? widget.initialPost;
    CommunityPostEntity? listPost;
    for (final item in listState.posts) {
      if (item.id == widget.postId) {
        listPost = item;
        break;
      }
    }
    final mergedPost = post == null ? null : _mergeReactionFromList(post, listPost);
    final reactionOverrides = ref.watch(communityReactionOverridesProvider);
    final effectivePost = mergedPost == null
        ? null
        : _applyReactionOverride(mergedPost, reactionOverrides[mergedPost.id]);

    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(92),
        child: Container(
          padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
          decoration: BoxDecoration(
            color: AppColorStyles.white,
            borderRadius: BorderRadius.circular(7),
          ),
          child: SizedBox(
            height: 56,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                  color: AppColorStyles.black,
                  onPressed: () => Navigator.of(context).pop(),
                ),
                const Expanded(child: SizedBox()),
                const SizedBox(width: 48),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const Divider(height: 1, color: AppColorStyles.gray4),
            Expanded(
              child: state.isLoading && post == null
                  ? const Center(child: CircularProgressIndicator())
                  : effectivePost == null
                  ? _buildError(state.errorMessage)
                  : _buildContent(
                      context,
                      ref,
                      effectivePost,
                      state.comments,
                      state.isLoadingCommentsMore,
                      state.commentsHasMore,
                    ),
            ),
            _buildCommentInputBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(
      BuildContext context,
      WidgetRef ref,
      CommunityPostEntity post,
      List<CommunityCommentEntity> comments,
      bool isLoadingCommentsMore,
      bool commentsHasMore,
      ) {
    final timeAgo = _formatTimeAgo(post.createdAt);
    final isEdited = post.updatedAt.isAfter(
      post.createdAt.add(const Duration(seconds: 1)),
    );
    final isOwner = post.author.nickname == _currentUserNickname;
    Future<void> onEdit() async {
      final updated = await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => CommunityCreateScreen(initialPost: post),
        ),
      );
      if (updated == true) {
        await ref
            .read(communityDetailNotifierProvider(post.id).notifier)
            .refresh();
      }
    }
    Future<Null> onDelete() async {
      final shouldDelete = await _confirmDelete(context);
      if (!shouldDelete) {
        return;
      }
      try {
        await ref.read(communityUseCaseProvider).deletePost(post.id);
        await ref.read(communityListNotifierProvider.notifier).loadPosts(
          refresh: true,
        );
        if (context.mounted) {
          Navigator.of(context).pop(true);
        }
      } catch (e) {
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    }
    final commentViewModels = comments
        .map((comment) => _CommentViewModel(
      id: comment.id,
      nickname: comment.author.nickname,
      profileImageUrl: comment.author.profileImageUrl,
      content: comment.content,
      likeCount: comment.likeCount,
      timeAgo: _formatTimeAgo(comment.createdAt),
      isLiked: comment.isLiked,
      isEdited: comment.updatedAt.isAfter(
        comment.createdAt.add(const Duration(seconds: 1)),
      ),
      isOwner: comment.author.nickname == _currentUserNickname,
    ))
        .toList();
    final sortedComments = _sortComments(commentViewModels, _commentSort);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(0, 11, 0, 0),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            decoration: BoxDecoration(
              color: AppColorStyles.white,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeaderRow(
                  nickname: post.author.nickname,
                  profileImageUrl: post.author.profileImageUrl,
                  timeAgo: timeAgo,
                  isEdited: isEdited,
                ),
                const SizedBox(height: 14),
                Text(
                  post.title,
                  style: KBODiaGothicTextStyle.medium(
                    fontSize: 14,
                    height: 1.4,
                    color: AppColorStyles.black,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  post.content,
                  style: KBODiaGothicTextStyle.light(
                    fontSize: 14,
                    height: 1.6,
                    color: AppColorStyles.black,
                  ),
                ),
                if (post.images.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Column(
                    children: [
                      for (final imageUrl in post.images)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxHeight: 280),
                              child: Image.network(
                                imageUrl,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    height: 160,
                                    color: AppColorStyles.gray4,
                                    alignment: Alignment.center,
                                    child: const Icon(
                                      Icons.image_not_supported_outlined,
                                      color: AppColorStyles.gray2,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 16),
                CommunityReactionRow(
                  commentCount: post.commentCount,
                  likeCount: post.likeCount,
                  isLiked: post.myReaction == 'LIKE',
                  isDisliked: post.myReaction == 'DISLIKE',
                  onLike: () {
                    ref
                        .read(communityDetailNotifierProvider(post.id).notifier)
                        .toggleReaction('LIKE');
                  },
                  onDislike: () {
                    ref
                        .read(communityDetailNotifierProvider(post.id).notifier)
                        .toggleReaction('DISLIKE');
                  },
                  trailing:
                  isOwner ? _OwnerActions(onEdit: onEdit, onDelete: onDelete) : null,
                  iconSize: 20,
                  likeCountGap: 4,
                  afterLikeGap: 14,
                  commentIconGap: 6,
                  afterCommentGap: 14,
                ),
              ],
            ),
          ),
          const SizedBox(height: 23),
          _CommentsSection(
            comments: sortedComments,
            sort: _commentSort,
            isLoadingMore: isLoadingCommentsMore,
            hasMore: commentsHasMore,
            onSortChange: (sort) {
              setState(() {
                _commentSort = sort;
              });
            },
            onLike: (commentId) => ref
                .read(communityDetailNotifierProvider(post.id).notifier)
                .toggleCommentLike(commentId),
            onLoadMore: () => ref
                .read(communityDetailNotifierProvider(post.id).notifier)
                .loadMoreComments(),
            onEditSave: (commentId, content) async {
              await ref
                  .read(communityDetailNotifierProvider(post.id).notifier)
                  .updateComment(commentId, content);
            },
            onDelete: (commentId) async {
              final shouldDelete = await _confirmDelete(context);
              if (!shouldDelete) {
                return;
              }
              await ref
                  .read(communityDetailNotifierProvider(post.id).notifier)
                  .deleteComment(commentId);
            },
          ),
        ],
      ),
    );
  }

  List<_CommentViewModel> _sortComments(
      List<_CommentViewModel> comments,
      CommentSort sort,
      ) {
    final sorted = List<_CommentViewModel>.from(comments);
    if (sort == CommentSort.recommended) {
      sorted.sort((a, b) => b.likeCount.compareTo(a.likeCount));
      return sorted;
    }
    return sorted;
  }

  Widget _buildError(String? message) {
    return Center(
      child: Text(
        message ?? '게시글을 불러오지 못했습니다.',
        style: KBODiaGothicTextStyle.medium(
          fontSize: 14,
          color: AppColorStyles.gray2,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Future<bool> _confirmDelete(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '정말 삭제하시겠습니까?',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColorStyles.black,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                '삭제된 데이터는 복구할 수 없습니다.',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColorStyles.gray2,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              OutlineButton(
                text: '취소',
                onPressed: () => Navigator.of(dialogContext).pop(false),
              ),
              const SizedBox(height: 12),
              OutlineButton(
                text: '삭제',
                borderColor: AppColorStyles.warning,
                textColor: AppColorStyles.warning,
                onPressed: () => Navigator.of(dialogContext).pop(true),
              ),
            ],
          ),
        );
      },
    );

    return result ?? false;
  }

  CommunityPostEntity _applyReactionOverride(
    CommunityPostEntity post,
    CommunityReactionEntity? override,
  ) {
    if (override == null) {
      return post;
    }
    return CommunityPostEntity(
      id: post.id,
      title: post.title,
      content: post.content,
      category: post.category,
      images: post.images,
      author: post.author,
      viewCount: post.viewCount,
      commentCount: post.commentCount,
      likeCount: override.likeCount,
      dislikeCount: override.dislikeCount,
      myReaction: override.reactionType,
      createdAt: post.createdAt,
      updatedAt: post.updatedAt,
    );
  }

  CommunityPostEntity _mergeReactionFromList(
    CommunityPostEntity post,
    CommunityPostEntity? listPost,
  ) {
    if (listPost == null) {
      return post;
    }
    return CommunityPostEntity(
      id: post.id,
      title: post.title,
      content: post.content,
      category: post.category,
      images: post.images,
      author: post.author,
      viewCount: post.viewCount,
      commentCount: listPost.commentCount,
      likeCount: listPost.likeCount,
      dislikeCount: listPost.dislikeCount,
      myReaction: listPost.myReaction,
      createdAt: post.createdAt,
      updatedAt: post.updatedAt,
    );
  }

  Widget _buildCommentInputBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        border: Border(
          top: BorderSide(color: AppColorStyles.gray4),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: AppColorStyles.gray5,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.centerLeft,
              child: TextField(
                controller: _commentController,
                decoration: InputDecoration(
                  hintText: '댓글을 남겨주세요.',
                  hintStyle: KBODiaGothicTextStyle.medium(
                    fontSize: 14,
                    color: AppColorStyles.gray2,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                style: KBODiaGothicTextStyle.medium(
                  fontSize: 14,
                  color: AppColorStyles.gray1,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: () async {
              final text = _commentController.text;
              await ref
                  .read(communityDetailNotifierProvider(widget.postId).notifier)
                  .createComment(text);
              _commentController.clear();
            },
            child: Text(
              '등록',
              style: KBODiaGothicTextStyle.medium(
                fontSize: 14,
                color: AppColorStyles.gray2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatTimeAgo(DateTime createdAt) {
    final diff = DateTime.now().difference(createdAt);
    if (diff.inMinutes < 1) return '방금 전';
    if (diff.inMinutes < 60) return '${diff.inMinutes}분 전';
    if (diff.inHours < 24) return '${diff.inHours}시간 전';
    if (diff.inDays < 7) return '${diff.inDays}일 전';
    final weeks = (diff.inDays / 7).floor();
    return '$weeks주 전';
  }
}

enum CommentSort {
  latest,
  recommended,
}

class _HeaderRow extends StatelessWidget {
  final String nickname;
  final String? profileImageUrl;
  final String timeAgo;
  final bool isEdited;

  const _HeaderRow({
    required this.nickname,
    required this.profileImageUrl,
    required this.timeAgo,
    this.isEdited = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CommunityUserAvatar(
          imageUrl: profileImageUrl,
          radius: 18,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            nickname,
            style: KBODiaGothicTextStyle.medium(
              fontSize: 14,
              height: 1.4,
              color: AppColorStyles.black,
            ),
          ),
        ),
        Text(
          isEdited ? '$timeAgo (수정됨)' : timeAgo,
          style: KBODiaGothicTextStyle.medium(
            fontSize: 13,
            height: 1.4,
            color: AppColorStyles.gray2,
          ),
        ),
      ],
    );
  }
}

class _OwnerActions extends StatelessWidget {
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _OwnerActions({
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        TextButton(
          onPressed: onEdit,
          style: TextButton.styleFrom(
            foregroundColor: AppColorStyles.gray2,
          ),
          child: const Text('수정'),
        ),
        TextButton(
          onPressed: onDelete,
          style: TextButton.styleFrom(
            foregroundColor: AppColorStyles.warning,
          ),
          child: const Text('삭제'),
        ),
      ],
    );
  }
}

class _CommentViewModel {
  final int id;
  final String nickname;
  final String? profileImageUrl;
  final String content;
  final int likeCount;
  final String timeAgo;
  final bool isLiked;
  final bool isEdited;
  final bool isOwner;

  const _CommentViewModel({
    required this.id,
    required this.nickname,
    required this.profileImageUrl,
    required this.content,
    required this.likeCount,
    required this.timeAgo,
    required this.isLiked,
    required this.isEdited,
    required this.isOwner,
  });
}

class _CommentsSection extends StatelessWidget {
  final List<_CommentViewModel> comments;
  final CommentSort sort;
  final bool isLoadingMore;
  final bool hasMore;
  final ValueChanged<CommentSort> onSortChange;
  final ValueChanged<int> onLike;
  final VoidCallback onLoadMore;
  final void Function(int commentId, String content) onEditSave;
  final ValueChanged<int> onDelete;

  const _CommentsSection({
    required this.comments,
    required this.sort,
    required this.isLoadingMore,
    required this.hasMore,
    required this.onSortChange,
    required this.onLike,
    required this.onLoadMore,
    required this.onEditSave,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                sort == CommentSort.latest ? '최신순' : '추천순',
                style: KBODiaGothicTextStyle.medium(
                  fontSize: 14,
                  color: AppColorStyles.black,
                ),
              ),
              const SizedBox(width: 6),
              PopupMenuButton<CommentSort>(
                padding: EdgeInsets.zero,
                icon: const Icon(
                  Icons.tune,
                  size: 18,
                  color: AppColorStyles.gray2,
                ),
                color: AppColorStyles.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(3),
                ),
                onSelected: onSortChange,
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: CommentSort.latest,
                    child: Text('최신순'),
                  ),
                  PopupMenuItem(
                    value: CommentSort.recommended,
                    child: Text('추천순'),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (comments.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Center(
                child: Text(
                  '아직 작성된 댓글이 없습니다.',
                  style: KBODiaGothicTextStyle.medium(
                    fontSize: 14,
                    color: AppColorStyles.gray2,
                  ),
                ),
              ),
            )
          else
            ...comments.map((comment) => _CommentItem(
              comment,
              onLike: () => onLike(comment.id),
              onEditSave: (content) => onEditSave(comment.id, content),
              onDelete: () => onDelete(comment.id),
            )),
          if (hasMore || isLoadingMore) ...[
            const SizedBox(height: 8),
            Center(
              child: isLoadingMore
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : TextButton(
                      onPressed: onLoadMore,
                      child: const Text('댓글 더보기'),
                    ),
            ),
          ],
        ],
      ),
    );
  }
}

class _CommentItem extends StatefulWidget {
  final _CommentViewModel comment;
  final VoidCallback onLike;
  final ValueChanged<String> onEditSave;
  final VoidCallback onDelete;

  const _CommentItem(
      this.comment, {
        required this.onLike,
        required this.onEditSave,
        required this.onDelete,
      });

  @override
  State<_CommentItem> createState() => _CommentItemState();
}

class _CommentItemState extends State<_CommentItem> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.comment.content);
    _focusNode = FocusNode();
  }

  @override
  void didUpdateWidget(covariant _CommentItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.comment.content != widget.comment.content && !_isEditing) {
      _controller.text = widget.comment.content;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _startEdit() {
    setState(() {
      _isEditing = true;
      _controller.text = widget.comment.content;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusNode.requestFocus();
      }
    });
  }

  void _cancelEdit() {
    setState(() {
      _isEditing = false;
      _controller.text = widget.comment.content;
    });
  }

  void _saveEdit() {
    final trimmed = _controller.text.trim();
    if (trimmed.isEmpty) {
      return;
    }
    widget.onEditSave(trimmed);
    setState(() {
      _isEditing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommunityUserAvatar(
            imageUrl: widget.comment.profileImageUrl,
            radius: 14,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      widget.comment.nickname,
                      style: KBODiaGothicTextStyle.medium(
                        fontSize: 14,
                        color: AppColorStyles.black,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                _isEditing
                    ? TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  autofocus: true,
                  cursorColor: AppColorStyles.black,
                  maxLines: null,
                  decoration: const InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: AppColorStyles.primary100),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppColorStyles.primary100),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppColorStyles.primary100),
                    ),
                  ),
                  style: KBODiaGothicTextStyle.medium(
                    fontSize: 14,
                    height: 1.6,
                    color: AppColorStyles.black,
                  ),
                )
                    : Text(
                  widget.comment.content,
                  style: KBODiaGothicTextStyle.medium(
                    fontSize: 14,
                    height: 1.6,
                    color: AppColorStyles.black,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    GestureDetector(
                      onTap: widget.onLike,
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: Icon(
                          widget.comment.isLiked
                              ? Icons.favorite
                              : Icons.favorite_border,
                          size: 20,
                          color: widget.comment.isLiked
                              ? const Color(0xFFFF5656)
                              : AppColorStyles.black,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${widget.comment.likeCount}',
                      style: KBODiaGothicTextStyle.medium(
                        fontSize: 14,
                        color: AppColorStyles.gray2,
                      ),
                    ),
                    const SizedBox(width: 18),
                    Text(
                      widget.comment.isEdited
                          ? '${widget.comment.timeAgo} (수정됨)'
                          : widget.comment.timeAgo,
                      style: KBODiaGothicTextStyle.medium(
                        fontSize: 14,
                        color: AppColorStyles.gray2,
                      ),
                    ),
                    if (widget.comment.isOwner) ...[
                      const Spacer(),
                      if (_isEditing) ...[
                        TextButton(
                          onPressed: _saveEdit,
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            foregroundColor: AppColorStyles.primary100,
                          ),
                          child: const Text('저장'),
                        ),
                        const SizedBox(width: 12),
                        TextButton(
                          onPressed: _cancelEdit,
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            foregroundColor: AppColorStyles.gray2,
                          ),
                          child: const Text('취소'),
                        ),
                      ] else ...[
                        TextButton(
                          onPressed: _startEdit,
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            foregroundColor: AppColorStyles.gray2,
                          ),
                          child: const Text('수정'),
                        ),
                        const SizedBox(width: 12),
                        TextButton(
                          onPressed: widget.onDelete,
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            foregroundColor: AppColorStyles.warning,
                          ),
                          child: const Text('삭제'),
                        ),
                      ],
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

