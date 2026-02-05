import '../dto/news_dto.dart';

/// 뉴스 DataSource 인터페이스
abstract class NewsDataSource {
  /// 뉴스 목록 조회
  /// [size] - 가져올 뉴스 개수 (기본값: 3, 최대: 50)
  Future<NewsListResponseDto> fetchNews({int size = 5});
}
