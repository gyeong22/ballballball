import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';

class CommentItemActions extends StatelessWidget {
  final int likeCount;
  final bool isLiked;
  final String timeAgo;
  final bool isEdited;
  final bool isOwner;
  final bool isEditing;
  final VoidCallback onLike;
  final VoidCallback onStartEdit;
  final VoidCallback onCancelEdit;
  final VoidCallback onSaveEdit;
  final VoidCallback onDelete;

  const CommentItemActions({
    super.key,
    required this.likeCount,
    required this.isLiked,
    required this.timeAgo,
    required this.isEdited,
    required this.isOwner,
    required this.isEditing,
    required this.onLike,
    required this.onStartEdit,
    required this.onCancelEdit,
    required this.onSaveEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: onLike,
          child: SizedBox(
            width: 20,
            height: 20,
            child: Icon(
              isLiked ? Icons.favorite : Icons.favorite_border,
              size: 20,
              color: isLiked ? const Color(0xFFFF5656) : AppColorStyles.black,
            ),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          '$likeCount',
          style: KBODiaGothicTextStyle.medium(
            fontSize: 14,
            color: AppColorStyles.gray2,
          ),
        ),
        const SizedBox(width: 18),
        Text(
          isEdited ? '$timeAgo (수정됨)' : timeAgo,
          style: KBODiaGothicTextStyle.medium(
            fontSize: 14,
            color: AppColorStyles.gray2,
          ),
        ),
        if (isOwner) ...[
          const Spacer(),
          if (isEditing) ...[
            TextButton(
              onPressed: onSaveEdit,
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
              onPressed: onCancelEdit,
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
              onPressed: onStartEdit,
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
              onPressed: onDelete,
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
    );
  }
}
