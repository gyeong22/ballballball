import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entity/news_entity.dart';

part 'news_state.freezed.dart';

/// 뉴스 상태
@freezed
class NewsState with _$NewsState {
  /// 초기 상태
  const factory NewsState.initial() = NewsStateInitial;

  /// 로딩 중
  const factory NewsState.loading() = NewsStateLoading;

  /// 로드 완료
  const factory NewsState.loaded({
    required List<NewsEntity> newsList,
  }) = NewsStateLoaded;

  /// 에러
  const factory NewsState.error({
    required String message,
  }) = NewsStateError;

  /// 빈 상태
  const factory NewsState.empty() = NewsStateEmpty;
}
