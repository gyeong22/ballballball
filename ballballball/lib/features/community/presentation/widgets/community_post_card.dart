import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../utils/time_formatter.dart';
import '../../domain/entity/community_post_entity.dart';
import 'community_reaction_row.dart';
import 'post_header_row.dart';

class CommunityPostCard extends StatelessWidget {
  final CommunityPostEntity post;
  final VoidCallback onMore;
  final VoidCallback onLike;
  final VoidCallback onNotInterested;

  const CommunityPostCard({
    super.key,
    required this.post,
    required this.onMore,
    required this.onLike,
    required this.onNotInterested,
  });

  @override
  Widget build(BuildContext context) {
    final timeAgo = formatTimeAgo(post.createdAt);
    final isEdited =
        post.updatedAt.isAfter(post.createdAt.add(const Duration(seconds: 1)));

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
          PostHeaderRow(
            nickname: post.author.nickname,
            profileImageUrl: post.author.profileImageUrl,
            timeAgo: timeAgo,
            isEdited: isEdited,
            nicknameStyle: KBODiaGothicTextStyle.light(
              fontSize: 14,
              height: 1.4,
              color: AppColorStyles.black,
            ),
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
            isNotInterested: post.myReaction == 'NOT_INTERESTED',
            commentCount: post.commentCount,
            likeCount: post.likeCount,
            onLike: onLike,
            onNotInterested: onNotInterested,
          ),
        ],
      ),
    );
  }
}
