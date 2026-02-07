import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../community/domain/entity/community_post_entity.dart';
import '../../../community/presentation/community_detail/community_detail_screen.dart';
import '../../../community/presentation/community_list/community_list_screen.dart';
import '../provider/popular_posts_provider.dart';

/// 인기 게시글 위젯 (홈 화면용)
class PopularPostsWidget extends ConsumerWidget {
  const PopularPostsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(popularPostsNotifierProvider);

    return state.when(
      initial: () => const _PopularPostsLoading(),
      loading: () => const _PopularPostsLoading(),
      loaded: (posts) => _PopularPostsContent(
        posts: posts,
        onPostTap: (post) => _onPostTap(context, post),
        onViewAllTap: () => _onViewAllTap(context),
      ),
      error: (message) => _PopularPostsError(
        onRetry: () => ref.read(popularPostsNotifierProvider.notifier).refresh(),
      ),
      empty: () => const SizedBox.shrink(),
    );
  }

  void _onPostTap(BuildContext context, CommunityPostEntity post) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CommunityDetailScreen(postId: post.id),
      ),
    );
  }

  void _onViewAllTap(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const CommunityListScreen(),
      ),
    );
  }
}

/// 인기 게시글 컨텐츠
class _PopularPostsContent extends StatelessWidget {
  final List<CommunityPostEntity> posts;
  final void Function(CommunityPostEntity) onPostTap;
  final VoidCallback onViewAllTap;

  const _PopularPostsContent({
    required this.posts,
    required this.onPostTap,
    required this.onViewAllTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 헤더
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '인기 게시글',
              style: PretendardTextStyle.bold(
                fontSize: 18,
                color: AppColorStyles.black,
              ),
            ),
            GestureDetector(
              onTap: onViewAllTap,
              child: Text(
                '전체보기',
                style: PretendardTextStyle.medium(
                  fontSize: 14,
                  color: AppColorStyles.gray2,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // 게시글 목록
        Container(
          decoration: BoxDecoration(
            color: AppColorStyles.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColorStyles.black.withValues(alpha: 0.06),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              for (int i = 0; i < posts.length; i++) ...[
                _PopularPostItem(
                  post: posts[i],
                  rank: i + 1,
                  onTap: () => onPostTap(posts[i]),
                ),
                if (i < posts.length - 1)
                  Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColorStyles.gray5,
                    indent: 16,
                    endIndent: 16,
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// 인기 게시글 아이템
class _PopularPostItem extends StatelessWidget {
  final CommunityPostEntity post;
  final int rank;
  final VoidCallback onTap;

  const _PopularPostItem({
    required this.post,
    required this.rank,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            // 순위
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: _getRankColor(rank),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Center(
                child: Text(
                  '$rank',
                  style: PretendardTextStyle.bold(
                    fontSize: 12,
                    color: AppColorStyles.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // 제목
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    post.title,
                    style: PretendardTextStyle.medium(
                      fontSize: 14,
                      color: AppColorStyles.black,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.favorite,
                        size: 12,
                        color: AppColorStyles.gray3,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '${post.likeCount}',
                        style: PretendardTextStyle.regular(
                          fontSize: 11,
                          color: AppColorStyles.gray2,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.chat_bubble_outline,
                        size: 12,
                        color: AppColorStyles.gray3,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '${post.commentCount}',
                        style: PretendardTextStyle.regular(
                          fontSize: 11,
                          color: AppColorStyles.gray2,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.visibility_outlined,
                        size: 12,
                        color: AppColorStyles.gray3,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '${post.viewCount}',
                        style: PretendardTextStyle.regular(
                          fontSize: 11,
                          color: AppColorStyles.gray2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // 화살표
            Icon(
              Icons.chevron_right,
              size: 20,
              color: AppColorStyles.gray3,
            ),
          ],
        ),
      ),
    );
  }

  Color _getRankColor(int rank) {
    switch (rank) {
      case 1:
        return AppColorStyles.primary100;
      case 2:
        return AppColorStyles.secondaryOrange100;
      case 3:
        return AppColorStyles.gray2;
      default:
        return AppColorStyles.gray3;
    }
  }
}

/// 로딩 위젯
class _PopularPostsLoading extends StatelessWidget {
  const _PopularPostsLoading();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '인기 게시글',
          style: PretendardTextStyle.bold(
            fontSize: 18,
            color: AppColorStyles.black,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          height: 150,
          decoration: BoxDecoration(
            color: AppColorStyles.gray5,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Center(
            child: CircularProgressIndicator(
              color: AppColorStyles.primary100,
              strokeWidth: 2,
            ),
          ),
        ),
      ],
    );
  }
}

/// 에러 위젯
class _PopularPostsError extends StatelessWidget {
  final VoidCallback onRetry;

  const _PopularPostsError({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '인기 게시글',
          style: PretendardTextStyle.bold(
            fontSize: 18,
            color: AppColorStyles.black,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          height: 150,
          decoration: BoxDecoration(
            color: AppColorStyles.gray5,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 32,
                  color: AppColorStyles.gray2,
                ),
                const SizedBox(height: 8),
                Text(
                  '게시글을 불러올 수 없습니다',
                  style: PretendardTextStyle.medium(
                    fontSize: 13,
                    color: AppColorStyles.gray2,
                  ),
                ),
                const SizedBox(height: 4),
                TextButton(
                  onPressed: onRetry,
                  child: Text(
                    '다시 시도',
                    style: PretendardTextStyle.medium(
                      fontSize: 13,
                      color: AppColorStyles.primary100,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
