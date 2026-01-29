import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';

/// 뉴스 카드 위젯 (이미지 + 제목)
///
/// 홈 화면에서 뉴스를 표시하는 이미지 카드입니다.
///
/// 사용 예시:
/// ```dart
/// NewsCard(
///   imageUrl: 'https://example.com/news.jpg',
///   title: "'누가 먼저 핸들 꺾나?' 조상우와 KIA, 캠프 명단 제외...",
///   onTap: () => _navigateToNewsDetail(),
/// )
/// ```
class NewsCard extends StatelessWidget {
  /// 뉴스 이미지 URL
  final String? imageUrl;

  /// 뉴스 이미지 위젯 (imageUrl 대신 사용 가능)
  final Widget? imageWidget;

  /// 뉴스 제목
  final String title;

  /// 탭 콜백
  final VoidCallback? onTap;

  /// 카드 너비 (기본: 153)
  final double width;

  /// 이미지 높이 (기본: 110)
  final double imageHeight;

  const NewsCard({
    super.key,
    this.imageUrl,
    this.imageWidget,
    required this.title,
    this.onTap,
    this.width = 153,
    this.imageHeight = 110,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 이미지
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: _buildImage(),
            ),
            const SizedBox(height: 8),
            // 제목
            Text(
              title,
              style: KBODiaGothicTextStyle.light(
                fontSize: 11,
                color: AppColorStyles.black,
                height: 1.45,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (imageWidget != null) {
      return SizedBox(
        width: width,
        height: imageHeight,
        child: imageWidget,
      );
    }

    if (imageUrl != null) {
      return Image.network(
        imageUrl!,
        width: width,
        height: imageHeight,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _buildPlaceholder();
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return _buildPlaceholder();
        },
      );
    }

    return _buildPlaceholder();
  }

  Widget _buildPlaceholder() {
    return Container(
      width: width,
      height: imageHeight,
      color: const Color(0xFFD9D9D9),
      child: const Center(
        child: Icon(
          Icons.image,
          size: 32,
          color: Color(0xFF9E9E9E),
        ),
      ),
    );
  }
}
