import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/providers/dio_provider.dart';
import 'news_data_source.dart';
import 'news_data_source_impl.dart';

part 'news_data_source_provider.g.dart';

/// 뉴스 DataSource Provider
@Riverpod(keepAlive: true)
NewsDataSource newsDataSource(NewsDataSourceRef ref) {
  final dio = ref.watch(dioProvider);
  return NewsDataSourceImpl(dio);
}
