import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../../domain/entity/community_post_entity.dart';

class CommunityPostCard extends StatelessWidget {
  final CommunityPostEntity post;
  final VoidCallback onMore;
  final VoidCallback onLike;
  final VoidCallback onDislike;

  const CommunityPostCard({
    super.key,
    required this.post,
    required this.onMore,
    required this.onLike,
    required this.onDislike,
  });

  @override
  Widget build(BuildContext context) {
    final timeAgo = _formatTimeAgo(post.createdAt);
    final isEdited = post.updatedAt.isAfter(post.createdAt.add(const Duration(seconds: 1)));

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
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
          const SizedBox(height: 8),
          Text(
            post.title,
            style: KBODiaGothicTextStyle.medium(
              fontSize: 14,
              height: 1.4,
              color: AppColorStyles.black,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            post.content,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: KBODiaGothicTextStyle.light(
              fontSize: 14,
              height: 1.6,
              color: AppColorStyles.black,
            ),
          ),
          const SizedBox(height: 4),
          GestureDetector(
            onTap: onMore,
            child: Text(
              '더보기',
              style: KBODiaGothicTextStyle.light(
                fontSize: 14,
                height: 1.6,
                color: AppColorStyles.primary100,
              ),
            ),
          ),
          if (post.images.isNotEmpty) ...[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 240),
                child: Image.network(
                  post.images.first,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 145,
                      color: AppColorStyles.gray4,
                      alignment: Alignment.center,
                      child: const Icon(Icons.image_not_supported_outlined),
                    );
                  },
                ),
              ),
            ),
          ],
          const SizedBox(height: 10),
          _ReactionRow(
            isLiked: post.myReaction == 'LIKE',
            isDisliked: post.myReaction == 'DISLIKE',
            commentCount: post.commentCount,
            onLike: onLike,
            onDislike: onDislike,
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
    return '${weeks}주 전';
  }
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
        CircleAvatar(
          radius: 14,
          backgroundColor: AppColorStyles.gray4,
          backgroundImage: profileImageUrl != null && profileImageUrl!.isNotEmpty
              ? NetworkImage(profileImageUrl!)
              : null,
          child: profileImageUrl == null || profileImageUrl!.isEmpty
              ? const Icon(Icons.person_outline, color: AppColorStyles.gray2)
              : null,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            nickname,
            style: KBODiaGothicTextStyle.light(
              fontSize: 14,
              height: 1.4,
              color: AppColorStyles.black,
            ),
          ),
        ),
        Text(
          isEdited ? '$timeAgo (수정됨)' : timeAgo,
          style: KBODiaGothicTextStyle.medium(
            fontSize: 14,
            height: 1.4,
            color: AppColorStyles.gray2,
          ),
        ),
      ],
    );
  }
}

class _ReactionRow extends StatelessWidget {
  final bool isLiked;
  final bool isDisliked;
  final int commentCount;
  final VoidCallback onLike;
  final VoidCallback onDislike;

  const _ReactionRow({
    required this.isLiked,
    required this.isDisliked,
    required this.commentCount,
    required this.onLike,
    required this.onDislike,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.zero,
          icon: Icon(
            isLiked ? Icons.favorite : Icons.favorite_border,
            size: 18,
            color: isLiked ? const Color(0xFFFF5656) : AppColorStyles.black,
          ),
          onPressed: onLike,
        ),
        const SizedBox(width: 8),
        IconButton(
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.zero,
          icon: Icon(
            Icons.sentiment_dissatisfied,
            size: 18,
            color: isDisliked ? AppColorStyles.primary100 : AppColorStyles.black,
          ),
          onPressed: onDislike,
        ),
        const SizedBox(width: 12),
        const Icon(Icons.chat_bubble_outline, size: 18),
        const SizedBox(width: 4),
        Text(
          '$commentCount',
          style: KBODiaGothicTextStyle.medium(
            fontSize: 14,
            height: 1.4,
            color: AppColorStyles.gray2,
          ),
        ),
      ],
    );
  }
}
