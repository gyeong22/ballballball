import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../domain/entity/community_comment_entity.dart';
import 'comment_item.dart';

class CommentSection extends StatefulWidget {
  final List<CommunityCommentEntity> comments;
  final bool isLoadingMore;
  final bool hasMore;
  final ValueChanged<int> onLike;
  final VoidCallback onLoadMore;
  final void Function(int commentId, String content) onEditSave;
  final ValueChanged<int> onDelete;
  final String currentUserNickname;
  final CommentSort initialSort;

  const CommentSection({
    super.key,
    required this.comments,
    required this.isLoadingMore,
    required this.hasMore,
    required this.onLike,
    required this.onLoadMore,
    required this.onEditSave,
    required this.onDelete,
    required this.currentUserNickname,
    this.initialSort = CommentSort.latest,
  });

  @override
  State<CommentSection> createState() => _CommentSectionState();
}

class _CommentSectionState extends State<CommentSection> {
  late CommentSort _sort;

  @override
  void initState() {
    super.initState();
    _sort = widget.initialSort;
  }

  @override
  Widget build(BuildContext context) {
    final sortedComments = _sortComments(widget.comments, _sort);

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
                _sort == CommentSort.latest ? '최신순' : '추천순',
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
                onSelected: (sort) {
                  setState(() {
                    _sort = sort;
                  });
                },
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
                currentUserNickname: widget.currentUserNickname,
                onLike: () => widget.onLike(comment.id),
                onEditSave: (content) =>
                    widget.onEditSave(comment.id, content),
                onDelete: () => widget.onDelete(comment.id),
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

enum CommentSort {
  latest,
  recommended,
}

List<CommunityCommentEntity> _sortComments(
  List<CommunityCommentEntity> comments,
  CommentSort sort,
) {
  final sorted = List<CommunityCommentEntity>.from(comments);
  if (sort == CommentSort.recommended) {
    sorted.sort((a, b) => b.likeCount.compareTo(a.likeCount));
  }
  return sorted;
}
