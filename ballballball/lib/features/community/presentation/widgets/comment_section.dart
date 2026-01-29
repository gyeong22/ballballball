import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../domain/entity/community_comment_entity.dart';
import 'comment_item.dart';

class CommentSection extends StatelessWidget {
  final List<CommunityCommentEntity> comments;
  final bool isLoadingMore;
  final bool hasMore;
  final VoidCallback onLoadMore;
  final void Function(int commentId, String content) onEditSave;
  final ValueChanged<int> onDelete;
  final String currentUserNickname;

  const CommentSection({
    super.key,
    required this.comments,
    required this.isLoadingMore,
    required this.hasMore,
    required this.onLoadMore,
    required this.onEditSave,
    required this.onDelete,
    required this.currentUserNickname,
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
          Text(
            '댓글 ${comments.length}',
            style: KBODiaGothicTextStyle.medium(
              fontSize: 14,
              color: AppColorStyles.black,
            ),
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
            ...comments.map(
              (comment) => CommentItem(
                comment: comment,
                currentUserNickname: currentUserNickname,
                onEditSave: (content) => onEditSave(comment.id, content),
                onDelete: () => onDelete(comment.id),
              ),
            ),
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
                      child: const Text('더 보기'),
                    ),
            ),
          ],
        ],
      ),
    );
  }
}
