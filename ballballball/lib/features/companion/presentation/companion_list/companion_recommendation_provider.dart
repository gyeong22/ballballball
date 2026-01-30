import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import '../../data/companion_list/data_source/companion_repository_provider.dart';
import 'companion_recommendation_state.dart';

part 'companion_recommendation_provider.g.dart';

const _uuid = Uuid();

/// 추천 동행 Notifier
@riverpod
class CompanionRecommendationNotifier extends _$CompanionRecommendationNotifier {
  // 세션 ID (앱 실행 중 유지, UUID 형식)
  String? _sessionId;

  String _getSessionId() {
    _sessionId ??= _uuid.v4();
    return _sessionId!;
  }

  @override
  CompanionRecommendationState build() {
    loadRecommendations();
    return const CompanionRecommendationState.initial();
  }

  /// 추천 동행 로드
  Future<void> loadRecommendations() async {
    state = const CompanionRecommendationState.loading();

    try {
      final repository = ref.read(companionRepositoryProvider);

      final recommendations = await repository.getRecommendations(
        sessionId: _getSessionId(),
        size: 3,
      );

      if (recommendations.isEmpty) {
        state = const CompanionRecommendationState.empty();
      } else {
        state = CompanionRecommendationState.loaded(
          recommendations: recommendations,
        );
      }
    } catch (e) {
      state = CompanionRecommendationState.error(message: e.toString());
    }
  }

  /// 새로고침
  Future<void> refresh() async {
    await loadRecommendations();
  }
}
