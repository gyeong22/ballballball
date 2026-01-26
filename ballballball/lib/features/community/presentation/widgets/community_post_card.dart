import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import 'community_reaction_row.dart';
import 'community_user_avatar.dart';
import '../../domain/entity/community_post_entity.dart';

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
            Padding(
              padding: const EdgeInsets.all(10),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(
                  height: 180,
                  width: double.infinity,
                  child: Image.network(
                    post.images.first,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 180,
                        color: AppColorStyles.gray4,
                        alignment: Alignment.center,
                        child: const Icon(Icons.image_not_supported_outlined),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 10),
          CommunityReactionRow(
            isLiked: post.myReaction == 'LIKE',
            isDisliked: post.myReaction == 'DISLIKE',
            commentCount: post.commentCount,
            likeCount: post.likeCount,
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
        CommunityUserAvatar(
          imageUrl: profileImageUrl,
          radius: 14,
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
