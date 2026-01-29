import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import 'section_header.dart';

/// 인기 게시글 아이템 위젯
///
/// 홈 화면에서 인기 게시글 목록의 각 아이템을 표시합니다.
///
/// 사용 예시:
/// ```dart
/// PopularPostItem(
///   title: '방금 내가 본게 현실일까',
///   likeCount: 10,
///   commentCount: 2,
///   onTap: () => _navigateToPostDetail(),
/// )
/// ```
class PopularPostItem extends StatelessWidget {
  /// 게시글 제목
  final String title;

  /// 좋아요 수
  final int likeCount;

  /// 댓글 수
  final int commentCount;

  /// 탭 콜백
  final VoidCallback? onTap;

  const PopularPostItem({
    super.key,
    required this.title,
    required this.likeCount,
    required this.commentCount,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            // 게시글 제목
            Expanded(
              child: Text(
                title,
                style: KBODiaGothicTextStyle.medium(
                  fontSize: 14,
                  color: AppColorStyles.black,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            // 좋아요 + 댓글 수
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 좋아요 아이콘
                const Icon(
                  Icons.favorite,
                  size: 14,
                  color: Color(0xFFFF5656),
                ),
                const SizedBox(width: 4),
                // 좋아요 수 (댓글 수)
                Text(
                  '$likeCount ($commentCount)',
                  style: KBODiaGothicTextStyle.medium(
                    fontSize: 14,
                    color: const Color(0xFF1E1C1C),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// 인기 게시글 섹션 위젯
///
/// 홈 화면에서 인기 게시글 목록 전체를 표시하는 섹션입니다.
///
/// 사용 예시:
/// ```dart
/// PopularPostsSection(
///   posts: [
///     PopularPostData(title: '방금 내가 본게 현실일까', likeCount: 10, commentCount: 2),
///     PopularPostData(title: '김도영 홈런', likeCount: 5, commentCount: 2),
///   ],
///   onViewAllTap: () => _navigateToCommunity(),
///   onPostTap: (index) => _navigateToPostDetail(index),
/// )
/// ```
class PopularPostsSection extends StatelessWidget {
  /// 게시글 목록
  final List<PopularPostData> posts;

  /// 전체보기 탭 콜백
  final VoidCallback? onViewAllTap;

  /// 게시글 탭 콜백
  final Function(int index)? onPostTap;

  /// 마스코트 이미지 위젯 (선택)
  final Widget? mascotImage;

  const PopularPostsSection({
    super.key,
    required this.posts,
    this.onViewAllTap,
    this.onPostTap,
    this.mascotImage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 헤더
                SectionHeader(
                  title: '인기 게시글',
                  onViewAllTap: onViewAllTap,
                ),
                const SizedBox(height: 12),

                // 게시글 목록
                ...posts.asMap().entries.map((entry) {
                  final index = entry.key;
                  final post = entry.value;
                  return PopularPostItem(
                    title: post.title,
                    likeCount: post.likeCount,
                    commentCount: post.commentCount,
                    onTap: onPostTap != null ? () => onPostTap!(index) : null,
                  );
                }),
              ],
            ),
          ),

          // 마스코트 이미지 (우측 하단)
          if (mascotImage != null)
            Positioned(
              right: 0,
              bottom: 0,
              child: mascotImage!,
            ),
        ],
      ),
    );
  }
}

/// 인기 게시글 데이터 클래스
class PopularPostData {
  /// 게시글 제목
  final String title;

  /// 좋아요 수
  final int likeCount;

  /// 댓글 수
  final int commentCount;

  /// 게시글 ID (선택)
  final String? id;

  const PopularPostData({
    required this.title,
    required this.likeCount,
    required this.commentCount,
    this.id,
  });
}
