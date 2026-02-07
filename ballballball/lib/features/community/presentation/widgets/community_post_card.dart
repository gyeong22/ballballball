import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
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
    final isEdited =
        post.updatedAt.isAfter(post.createdAt.add(const Duration(seconds: 1)));

    return GestureDetector(
      onTap: onMore,
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 2,
        color: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PostHeaderRow(
              nickname: post.author.nickname,
              profileImageKey: post.author.profileImageKey,
              createdAt: post.createdAt,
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
            Text(
              '더보기',
              style: KBODiaGothicTextStyle.light(
                fontSize: 14,
                height: 1.6,
                color: AppColorStyles.primary100,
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
            GestureDetector(
              onTap: () {}, // 빈 탭 핸들러로 터치 이벤트가 상위로 전파되지 않도록 차단
              child: CommunityReactionRow(
                isLiked: post.myReaction == 'LIKE',
                isNotInterested: post.myReaction == 'NOT_INTERESTED',
                commentCount: post.commentCount,
                likeCount: post.likeCount,
                onLike: onLike,
                onNotInterested: onNotInterested,
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }
}
