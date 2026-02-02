import 'dart:async';

import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';

/// 뉴스 데이터 모델
class NewsItem {
  final String imageUrl;
  final String title;

  const NewsItem({
    required this.imageUrl,
    required this.title,
  });
}

/// 뉴스 카드 위젯
///
/// 365x408 크기의 이미지 카드로 corner radius 30
/// 20% opacity 검은색 오버레이와 함께 제목 표시
class NewsCard extends StatelessWidget {
  final NewsItem newsItem;
  final VoidCallback? onTap;

  const NewsCard({
    super.key,
    required this.newsItem,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 365,
        height: 408,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: AppColorStyles.gray4,
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 배경 이미지
            Image.network(
              newsItem.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: AppColorStyles.gray3,
                  child: const Center(
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      size: 48,
                      color: AppColorStyles.gray2,
                    ),
                  ),
                );
              },
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: AppColorStyles.gray4,
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: AppColorStyles.primary100,
                    ),
                  ),
                );
              },
            ),
            // 20% opacity 검은색 오버레이
            Container(
              decoration: BoxDecoration(
                color: AppColorStyles.black.withValues(alpha: 0.2),
              ),
            ),
            // 기사 제목 (왼쪽 하단)
            Positioned(
              left: 20,
              bottom: 24,
              right: 80,
              child: Text(
                newsItem.title,
                style: PretendardTextStyle.semiBold(
                  fontSize: 18,
                  color: AppColorStyles.white,
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 뉴스 카드 캐러셀 위젯
class NewsCarousel extends StatefulWidget {
  final List<NewsItem> newsItems;
  final Function(int index, NewsItem item)? onItemTap;

  const NewsCarousel({
    super.key,
    required this.newsItems,
    this.onItemTap,
  });

  @override
  State<NewsCarousel> createState() => _NewsCarouselState();
}

class _NewsCarouselState extends State<NewsCarousel> {
  late final PageController _pageController;
  int _currentPage = 0;

  Timer? _autoPlayTimer;

  static const Duration _autoPlayInterval = Duration(seconds:3);
  static const Duration _autoPlayAnimationDuration = Duration(milliseconds: 450);
  static const Curve _autoPlayCurve = Curves.easeOutCubic;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 1.0);

    _startAutoPlay();
  }

  void _startAutoPlay() {
    // 아이템이 2개 미만이면 자동 넘김 의미가 적어서 종료(선택)
    if (widget.newsItems.length < 2) return;

    _autoPlayTimer?.cancel();
    _autoPlayTimer = Timer.periodic(_autoPlayInterval, (_) {
      if (!mounted) return;
      if (!_pageController.hasClients) return;

      final nextPage = (_currentPage + 1) % widget.newsItems.length;

      _pageController.animateToPage(
        nextPage,
        duration: _autoPlayAnimationDuration,
        curve: _autoPlayCurve,
      );
    });
  }

  void _stopAutoPlay() {
    _autoPlayTimer?.cancel();
    _autoPlayTimer = null;
  }

  @override
  void didUpdateWidget(covariant NewsCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 데이터 개수가 바뀌는 경우 타이머 로직 안전하게 재시작
    if (oldWidget.newsItems.length != widget.newsItems.length) {
      // 현재 페이지가 범위를 벗어나면 보정
      if (_currentPage >= widget.newsItems.length) {
        _currentPage = 0;
        if (_pageController.hasClients) {
          _pageController.jumpToPage(0);
        }
      }
      _startAutoPlay();
    }
  }

  @override
  void dispose() {
    _stopAutoPlay();
    _pageController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    if (widget.newsItems.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 408,
      child: Stack(
        children: [
          // 사용자가 손으로 스와이프할 때 잠깐 멈추고, 끝나면 다시 시작하고 싶으면 아래 NotificationListener 추가(선택)
          NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification is ScrollStartNotification) {
                _stopAutoPlay();
              } else if (notification is ScrollEndNotification) {
                _startAutoPlay();
              }
              return false;
            },
            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.newsItems.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: NewsCard(
                    newsItem: widget.newsItems[index],
                    onTap: () => widget.onItemTap?.call(index, widget.newsItems[index]),
                  ),
                );
              },
            ),
          ),

          Positioned(
            right: 30,
            bottom: 24,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColorStyles.black.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${_currentPage + 1}/${widget.newsItems.length}',
                style: PretendardTextStyle.medium(
                  fontSize: 12,
                  color: AppColorStyles.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}