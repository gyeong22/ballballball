import 'package:dio/dio.dart';
import '../dto/news_dto.dart';
import 'news_data_source.dart';

/// 뉴스 DataSource 실제 API 구현
class NewsDataSourceImpl implements NewsDataSource {
  final Dio _dio;

  NewsDataSourceImpl(this._dio);

  @override
  Future<NewsListResponseDto> fetchNews({int size = 5}) async {
    final response = await _dio.get(
      '/api/v1/news',
      queryParameters: {
        'size': size,
      },
    );

    // API 응답 구조:
    // {
    //   "success": true,
    //   "code": "SUCCESS",
    //   "message": null,
    //   "data": {
    //     "items": [...]
    //   }
    // }

    final data = response.data['data'] as Map<String, dynamic>;
    return NewsListResponseDto.fromJson(data);
  }
}
