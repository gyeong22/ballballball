import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';

/// 뉴스 리스트 아이템 위젯
///
/// 홈 화면에서 뉴스 목록의 각 아이템을 표시합니다.
///
/// 사용 예시:
/// ```dart
/// NewsListItem(
///   title: '[오피셜] KIA, FA 특급 불펜 끝내 사라졌다! 日 스프링캠프 참가...',
///   onTap: () => _navigateToNewsDetail(),
/// )
/// ```
class NewsListItem extends StatelessWidget {
  /// 뉴스 제목
  final String title;

  /// 탭 콜백
  final VoidCallback? onTap;

  /// 상단 구분선 표시 여부
  final bool showTopDivider;

  const NewsListItem({
    super.key,
    required this.title,
    this.onTap,
    this.showTopDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          if (showTopDivider)
            const Divider(
              height: 1,
              thickness: 1,
              color: Color(0xFFA6A2A2),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                title,
                style: KBODiaGothicTextStyle.light(
                  fontSize: 11,
                  color: AppColorStyles.black,
                  height: 1.45,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 뉴스 데이터 클래스
class NewsData {
  /// 뉴스 ID
  final String? id;

  /// 뉴스 제목
  final String title;

  /// 뉴스 이미지 URL
  final String? imageUrl;

  /// 뉴스 링크
  final String? link;

  const NewsData({
    this.id,
    required this.title,
    this.imageUrl,
    this.link,
  });
}

/// 뉴스 섹션 위젯
///
/// 홈 화면에서 팀 뉴스 전체 섹션을 표시합니다.
/// 상단에 이미지 카드 2개, 하단에 텍스트 리스트 형태입니다.
///
/// 사용 예시:
/// ```dart
/// NewsSection(
///   teamName: 'KIA',
///   featuredNews: [
///     NewsData(title: '...', imageUrl: '...'),
///     NewsData(title: '...', imageUrl: '...'),
///   ],
///   newsList: [
///     NewsData(title: '[오피셜] KIA, FA 특급 불펜...'),
///     NewsData(title: '[오피셜] KIA, FA 특급 불펜...'),
///   ],
///   onNewsTap: (news) => _navigateToNewsDetail(news),
/// )
/// ```
class NewsSection extends StatelessWidget {
  /// 팀명 (제목에 표시)
  final String teamName;

  /// 주요 뉴스 (이미지 카드로 표시, 최대 2개)
  final List<NewsData> featuredNews;

  /// 뉴스 리스트 (텍스트 리스트로 표시)
  final List<NewsData> newsList;

  /// 뉴스 탭 콜백
  final Function(NewsData news)? onNewsTap;

  const NewsSection({
    super.key,
    required this.teamName,
    required this.featuredNews,
    required this.newsList,
    this.onNewsTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 섹션 제목
            Text(
              '오늘의 $teamName 뉴스',
              style: KBODiaGothicTextStyle.bold(
                fontSize: 16,
                color: AppColorStyles.black,
              ),
            ),
            const SizedBox(height: 16),

            // 주요 뉴스 카드들
            if (featuredNews.isNotEmpty)
              Row(
                children: [
                  if (featuredNews.isNotEmpty)
                    Expanded(
                      child: _buildFeaturedNewsCard(featuredNews[0]),
                    ),
                  if (featuredNews.length > 1) ...[
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildFeaturedNewsCard(featuredNews[1]),
                    ),
                  ],
                ],
              ),

            // 뉴스 리스트
            if (newsList.isNotEmpty) ...[
              const SizedBox(height: 12),
              ...newsList.map((news) => NewsListItem(
                    title: news.title,
                    onTap: onNewsTap != null ? () => onNewsTap!(news) : null,
                  )),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedNewsCard(NewsData news) {
    return GestureDetector(
      onTap: onNewsTap != null ? () => onNewsTap!(news) : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 이미지
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: news.imageUrl != null
                ? Image.network(
                    news.imageUrl!,
                    height: 110,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return _buildPlaceholder();
                    },
                  )
                : _buildPlaceholder(),
          ),
          const SizedBox(height: 8),
          // 제목
          Text(
            news.title,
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
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      height: 110,
      width: double.infinity,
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
