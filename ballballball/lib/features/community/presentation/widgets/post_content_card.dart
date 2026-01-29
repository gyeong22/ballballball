import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../utils/time_formatter.dart';
import '../../domain/entity/community_post_entity.dart';
import 'community_reaction_row.dart';
import 'post_header_row.dart';
import 'post_owner_actions.dart';

class PostContentCard extends StatelessWidget {
  final CommunityPostEntity post;
  final bool isOwner;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onLike;
  final VoidCallback onNotInterested;

  const PostContentCard({
    super.key,
    required this.post,
    required this.isOwner,
    required this.onEdit,
    required this.onDelete,
    required this.onLike,
    required this.onNotInterested,
  });

  @override
  Widget build(BuildContext context) {
    final timeAgo = formatTimeAgo(post.createdAt);
    final isEdited = post.updatedAt.isAfter(
      post.createdAt.add(const Duration(seconds: 1)),
    );

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PostHeaderRow(
            nickname: post.author.nickname,
            profileImageUrl: post.author.profileImageUrl,
            timeAgo: timeAgo,
            isEdited: isEdited,
            avatarRadius: 18,
            nicknameFontSize: 14,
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
            isNotInterested: post.myReaction == 'NOT_INTERESTED',
            onLike: onLike,
            onNotInterested: onNotInterested,
            trailing: isOwner
                ? PostOwnerActions(onEdit: onEdit, onDelete: onDelete)
                : null,
            iconSize: 20,
            likeCountGap: 4,
            afterLikeGap: 14,
            commentIconGap: 6,
            afterCommentGap: 14,
          ),
        ],
      ),
    );
  }
}
