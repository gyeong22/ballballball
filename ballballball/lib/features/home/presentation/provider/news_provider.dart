import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/data_source/news_data_source_provider.dart';
import '../../data/mapper/news_mapper.dart';
import '../../domain/entity/news_entity.dart';
import 'news_state.dart';

part 'news_provider.g.dart';

/// 홈 화면 뉴스 Notifier (5개)
@riverpod
class HomeNewsNotifier extends _$HomeNewsNotifier {
  @override
  NewsState build() {
    loadNews();
    return const NewsState.initial();
  }

  /// 뉴스 로드
  Future<void> loadNews() async {
    state = const NewsState.loading();

    try {
      final dataSource = ref.read(newsDataSourceProvider);
      final response = await dataSource.fetchNews(size: 5);
      final newsList = NewsMapper.toEntityList(response.items);

      if (newsList.isEmpty) {
        state = const NewsState.empty();
      } else {
        state = NewsState.loaded(newsList: newsList);
      }
    } catch (e) {
      state = NewsState.error(message: e.toString());
    }
  }

  /// 새로고침
  Future<void> refresh() async {
    await loadNews();
  }
}

/// 뉴스 목록 화면 Notifier (전체 뉴스)
@riverpod
class NewsListNotifier extends _$NewsListNotifier {
  @override
  NewsState build() {
    loadNews();
    return const NewsState.initial();
  }

  /// 뉴스 로드 (최대 50개)
  Future<void> loadNews() async {
    state = const NewsState.loading();

    try {
      final dataSource = ref.read(newsDataSourceProvider);
      final response = await dataSource.fetchNews(size: 50);
      final newsList = NewsMapper.toEntityList(response.items);

      if (newsList.isEmpty) {
        state = const NewsState.empty();
      } else {
        state = NewsState.loaded(newsList: newsList);
      }
    } catch (e) {
      state = NewsState.error(message: e.toString());
    }
  }

  /// 새로고침
  Future<void> refresh() async {
    await loadNews();
  }
}

/// 뉴스 엔티티를 뉴스 카드용 NewsItem으로 변환하는 Provider
@riverpod
List<NewsEntity> homeNewsList(HomeNewsListRef ref) {
  final state = ref.watch(homeNewsNotifierProvider);
  return state.maybeWhen(
    loaded: (newsList) => newsList,
    orElse: () => [],
  );
}
