import 'dart:async';

import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../domain/entity/news_entity.dart';

/// 뉴스 카드 위젯
///
/// 365x408 크기의 이미지 카드로 corner radius 30
/// 20% opacity 검은색 오버레이와 함께 제목 표시
class NewsCard extends StatelessWidget {
  final NewsEntity news;
  final VoidCallback? onTap;

  const NewsCard({
    super.key,
    required this.news,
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
              news.displayImageUrl,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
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
                news.title,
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
  final List<NewsEntity> newsList;
  final Function(int index, NewsEntity news)? onItemTap;
  final VoidCallback? onViewAllTap;

  const NewsCarousel({
    super.key,
    required this.newsList,
    this.onItemTap,
    this.onViewAllTap,
  });

  @override
  State<NewsCarousel> createState() => _NewsCarouselState();
}

class _NewsCarouselState extends State<NewsCarousel> {
  late final PageController _pageController;
  int _currentPage = 0;

  Timer? _autoPlayTimer;

  static const Duration _autoPlayInterval = Duration(seconds: 3);
  static const Duration _autoPlayAnimationDuration = Duration(milliseconds: 450);
  static const Curve _autoPlayCurve = Curves.easeOutCubic;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 1.0);

    _startAutoPlay();
  }

  void _startAutoPlay() {
    if (widget.newsList.length < 2) return;

    _autoPlayTimer?.cancel();
    _autoPlayTimer = Timer.periodic(_autoPlayInterval, (_) {
      if (!mounted) return;
      if (!_pageController.hasClients) return;

      final nextPage = (_currentPage + 1) % widget.newsList.length;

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

    if (oldWidget.newsList.length != widget.newsList.length) {
      if (_currentPage >= widget.newsList.length) {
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
    if (widget.newsList.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 헤더 (전체보기 버튼 포함)
        if (widget.onViewAllTap != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '야구 뉴스',
                  style: PretendardTextStyle.bold(
                    fontSize: 18,
                    color: AppColorStyles.black,
                  ),
                ),
                GestureDetector(
                  onTap: widget.onViewAllTap,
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
          ),
        // 캐러셀
        SizedBox(
          height: 408,
          child: Stack(
            children: [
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
                  itemCount: widget.newsList.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: NewsCard(
                        news: widget.newsList[index],
                        onTap: () => widget.onItemTap?.call(index, widget.newsList[index]),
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
                    '${_currentPage + 1}/${widget.newsList.length}',
                    style: PretendardTextStyle.medium(
                      fontSize: 12,
                      color: AppColorStyles.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// 뉴스 로딩 위젯
class NewsCarouselLoading extends StatelessWidget {
  const NewsCarouselLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            '야구 뉴스',
            style: PretendardTextStyle.bold(
              fontSize: 18,
              color: AppColorStyles.black,
            ),
          ),
        ),
        Container(
          height: 408,
          decoration: BoxDecoration(
            color: AppColorStyles.gray4,
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Center(
            child: CircularProgressIndicator(
              color: AppColorStyles.primary100,
            ),
          ),
        ),
      ],
    );
  }
}

/// 뉴스 에러 위젯
class NewsCarouselError extends StatelessWidget {
  final VoidCallback? onRetry;

  const NewsCarouselError({
    super.key,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            '야구 뉴스',
            style: PretendardTextStyle.bold(
              fontSize: 18,
              color: AppColorStyles.black,
            ),
          ),
        ),
        Container(
          height: 408,
          decoration: BoxDecoration(
            color: AppColorStyles.gray4,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 48,
                  color: AppColorStyles.gray2,
                ),
                const SizedBox(height: 16),
                Text(
                  '뉴스를 불러올 수 없습니다',
                  style: PretendardTextStyle.medium(
                    fontSize: 16,
                    color: AppColorStyles.gray2,
                  ),
                ),
                if (onRetry != null) ...[
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: onRetry,
                    child: Text(
                      '다시 시도',
                      style: PretendardTextStyle.medium(
                        fontSize: 14,
                        color: AppColorStyles.primary100,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
