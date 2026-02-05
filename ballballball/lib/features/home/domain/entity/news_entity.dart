/// 뉴스 아이템 엔티티
class NewsEntity {
  final int newsId;
  final String title;
  final String url;
  final String? imageUrl;
  final DateTime? publishedAt;

  const NewsEntity({
    required this.newsId,
    required this.title,
    required this.url,
    this.imageUrl,
    this.publishedAt,
  });

  /// 기본 이미지 URL (이미지가 없을 때 사용)
  /// TODO: 뽈뽈이 이미지로 변경
  String get displayImageUrl =>
      imageUrl ?? 'https://via.placeholder.com/365x408?text=No+Image';
}
