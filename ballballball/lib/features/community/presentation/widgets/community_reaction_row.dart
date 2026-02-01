import 'package:flutter/material.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';

class CommunityReactionRow extends StatelessWidget {
  final int commentCount;
  final int likeCount;
  final bool isLiked;
  final bool isNotInterested;
  final VoidCallback onLike;
  final VoidCallback onNotInterested;
  final Widget? trailing;
  final double iconSize;
  final double likeCountGap;
  final double afterLikeGap;
  final double commentIconGap;
  final double afterCommentGap;

  const CommunityReactionRow({
    super.key,
    required this.commentCount,
    required this.likeCount,
    required this.isLiked,
    required this.isNotInterested,
    required this.onLike,
    required this.onNotInterested,
    this.trailing,
    this.iconSize = 18,
    this.likeCountGap = 4,
    this.afterLikeGap = 12,
    this.commentIconGap = 4,
    this.afterCommentGap = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: onLike,
          child: SizedBox(
            width: iconSize,
            height: iconSize,
            child: Icon(
              isLiked ? Icons.favorite : Icons.favorite_border,
              size: iconSize,
              color: isLiked ? const Color(0xFFFF5656) : AppColorStyles.black,
            ),
          ),
        ),
        if (likeCountGap > 0) SizedBox(width: likeCountGap),
        Text(
          '$likeCount',
          style: KBODiaGothicTextStyle.medium(
            fontSize: 14,
            height: 1.4,
            color: AppColorStyles.gray2,
          ),
        ),
        if (afterLikeGap > 0) SizedBox(width: afterLikeGap),
        Icon(Icons.chat_bubble_outline, size: iconSize),
        if (commentIconGap > 0) SizedBox(width: commentIconGap),
        Text(
          '$commentCount',
          style: KBODiaGothicTextStyle.medium(
            fontSize: 14,
            height: 1.4,
            color: AppColorStyles.gray2,
          ),
        ),
        if (afterCommentGap > 0) SizedBox(width: afterCommentGap),
        GestureDetector(
          onTap: onNotInterested,
          child: SizedBox(
            width: iconSize,
            height: iconSize,
            child: Icon(
              Icons.sentiment_dissatisfied,
              size: iconSize,
              color:
              isNotInterested ? AppColorStyles.primary100 : AppColorStyles.black,
            ),
          ),
        ),
        if (trailing != null) ...[
          const Spacer(),
          trailing!,
        ],
      ],
    );
  }
}
