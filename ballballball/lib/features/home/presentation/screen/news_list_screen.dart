import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../domain/entity/news_entity.dart';
import '../provider/news_provider.dart';
import 'news_detail_screen.dart';

/// 뉴스 목록 화면
class NewsListScreen extends ConsumerWidget {
  const NewsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(newsListNotifierProvider);

    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColorStyles.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          '야구 뉴스',
          style: PretendardTextStyle.semiBold(
            fontSize: 18,
            color: AppColorStyles.black,
          ),
        ),
        centerTitle: true,
      ),
      body: state.when(
        initial: () => const SizedBox.shrink(),
        loading: () => const Center(
          child: CircularProgressIndicator(
            color: AppColorStyles.primary100,
          ),
        ),
        loaded: (newsList) => RefreshIndicator(
          onRefresh: () async {
            await ref.read(newsListNotifierProvider.notifier).refresh();
          },
          color: AppColorStyles.primary100,
          child: ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: newsList.length,
            separatorBuilder: (context, index) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final news = newsList[index];
              return _NewsListItem(
                news: news,
                onTap: () => _onNewsTap(context, news),
              );
            },
          ),
        ),
        error: (message) => _buildErrorWidget(context, ref, message),
        empty: () => _buildEmptyWidget(),
      ),
    );
  }

  void _onNewsTap(BuildContext context, NewsEntity news) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => NewsDetailScreen(news: news),
      ),
    );
  }

  Widget _buildErrorWidget(BuildContext context, WidgetRef ref, String message) {
    return Center(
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
          const SizedBox(height: 8),
          TextButton(
            onPressed: () {
              ref.read(newsListNotifierProvider.notifier).refresh();
            },
            child: Text(
              '다시 시도',
              style: PretendardTextStyle.medium(
                fontSize: 14,
                color: AppColorStyles.primary100,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.newspaper_outlined,
            size: 48,
            color: AppColorStyles.gray2,
          ),
          const SizedBox(height: 16),
          Text(
            '뉴스가 없습니다',
            style: PretendardTextStyle.medium(
              fontSize: 16,
              color: AppColorStyles.gray2,
            ),
          ),
        ],
      ),
    );
  }
}

/// 뉴스 목록 아이템 위젯
class _NewsListItem extends StatelessWidget {
  final NewsEntity news;
  final VoidCallback onTap;

  const _NewsListItem({
    required this.news,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColorStyles.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColorStyles.black.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Row(
          children: [
            // 썸네일 이미지
            SizedBox(
              width: 120,
              height: 90,
              child: Image.network(
                news.displayImageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: AppColorStyles.gray4,
                    child: const Center(
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        size: 32,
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
                        strokeWidth: 2,
                        color: AppColorStyles.primary100,
                      ),
                    ),
                  );
                },
              ),
            ),
            // 제목
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      news.title,
                      style: PretendardTextStyle.semiBold(
                        fontSize: 14,
                        color: AppColorStyles.black,
                        height: 1.4,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (news.publishedAt != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        _formatDate(news.publishedAt!),
                        style: PretendardTextStyle.regular(
                          fontSize: 12,
                          color: AppColorStyles.gray2,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            // 화살표 아이콘
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppColorStyles.gray2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 60) {
      return '${diff.inMinutes}분 전';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}시간 전';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}일 전';
    } else {
      return '${date.month}/${date.day}';
    }
  }
}
