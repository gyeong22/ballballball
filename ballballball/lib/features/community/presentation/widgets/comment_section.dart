import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../domain/entity/community_comment_entity.dart';
import 'comment_item.dart';

enum CommentSortType { latest, popular }

class CommentSection extends StatefulWidget {
  final List<CommunityCommentEntity> comments;
  final bool isLoadingMore;
  final bool hasMore;
  final VoidCallback onLoadMore;
  final void Function(int commentId, String content) onEditSave;
  final ValueChanged<int> onDelete;
  final ValueChanged<int> onLike;
  final String currentUserId;
  final String currentUserNickname;

  const CommentSection({
    super.key,
    required this.comments,
    required this.isLoadingMore,
    required this.hasMore,
    required this.onLoadMore,
    required this.onEditSave,
    required this.onDelete,
    required this.onLike,
    required this.currentUserId,
    required this.currentUserNickname,
  });

  @override
  State<CommentSection> createState() => _CommentSectionState();
}

class _CommentSectionState extends State<CommentSection> {
  CommentSortType _sortType = CommentSortType.latest;

  List<CommunityCommentEntity> get _sortedComments {
    final sorted = List<CommunityCommentEntity>.from(widget.comments);
    if (_sortType == CommentSortType.latest) {
      sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } else if (_sortType == CommentSortType.popular) {
      sorted.sort((a, b) => b.likeCount.compareTo(a.likeCount));
    }
    return sorted;
  }

  void _showSortMenu(BuildContext context, Offset position) async {
    final result = await showMenu<CommentSortType>(
      context: context,
      position: RelativeRect.fromLTRB(
        position.dx - 89,
        position.dy,
        position.dx,
        position.dy + 58,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(3),
      ),
      color: AppColorStyles.white,
      elevation: 4,
      items: [
        PopupMenuItem<CommentSortType>(
          value: CommentSortType.latest,
          height: 29,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            '최신순',
            style: KBODiaGothicTextStyle.medium(
              fontSize: 14,
              color: AppColorStyles.black,
            ),
          ),
        ),
        PopupMenuItem<CommentSortType>(
          value: CommentSortType.popular,
          height: 29,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            '추천순',
            style: KBODiaGothicTextStyle.medium(
              fontSize: 14,
              color: AppColorStyles.black,
            ),
          ),
        ),
      ],
    );
    if (result != null) {
      setState(() => _sortType = result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final sortedComments = _sortedComments;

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
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: GestureDetector(
              onTapDown: (details) {
                _showSortMenu(context, details.globalPosition);
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _sortType == CommentSortType.latest ? '최신순' : '추천순',
                    style: KBODiaGothicTextStyle.medium(
                      fontSize: 14,
                      color: AppColorStyles.black,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.tune,
                    size: 24,
                    color: AppColorStyles.gray2,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (sortedComments.isEmpty)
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
            ...sortedComments.map(
              (comment) => CommentItem(
                comment: comment,
                currentUserId: widget.currentUserId,
                currentUserNickname: widget.currentUserNickname,
                onEditSave: (content) => widget.onEditSave(comment.id, content),
                onDelete: () => widget.onDelete(comment.id),
                onLike: () => widget.onLike(comment.id),
              ),
            ),
          if (widget.hasMore || widget.isLoadingMore) ...[
            const SizedBox(height: 8),
            Center(
              child: widget.isLoadingMore
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : TextButton(
                      onPressed: widget.onLoadMore,
                      child: const Text('더 보기'),
                    ),
            ),
          ],
        ],
      ),
    );
  }
}
