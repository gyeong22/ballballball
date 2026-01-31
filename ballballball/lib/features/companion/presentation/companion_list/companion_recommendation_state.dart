import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/companion_list/companion_list_entity.dart';

part 'companion_recommendation_state.freezed.dart';

/// 추천 동행 상태
@freezed
class CompanionRecommendationState with _$CompanionRecommendationState {
  const factory CompanionRecommendationState.initial() = _Initial;
  const factory CompanionRecommendationState.loading() = _Loading;
  const factory CompanionRecommendationState.loaded({
    required List<CompanionEntity> recommendations,
    required String requestId,
  }) = _Loaded;
  const factory CompanionRecommendationState.error({
    required String message,
  }) = _Error;
  const factory CompanionRecommendationState.empty() = _Empty;
}
