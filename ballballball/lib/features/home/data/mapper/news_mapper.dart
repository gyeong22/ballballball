import '../../domain/entity/news_entity.dart';
import '../dto/news_dto.dart';

/// 뉴스 DTO를 엔티티로 변환하는 매퍼
class NewsMapper {
  /// NewsItemDto를 NewsEntity로 변환
  static NewsEntity toEntity(NewsItemDto dto) {
    return NewsEntity(
      newsId: dto.newsId,
      title: dto.title,
      url: dto.url,
      imageUrl: dto.imageUrl,
      publishedAt: dto.publishedAt,
    );
  }

  /// NewsItemDto 리스트를 NewsEntity 리스트로 변환
  static List<NewsEntity> toEntityList(List<NewsItemDto> dtos) {
    return dtos.map(toEntity).toList();
  }
}
