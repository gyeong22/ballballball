import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/auth/auth_provider.dart';
import '../../../../core/providers/dio_provider.dart';

class ParticipatedCompanionItem {
  final int id;
  final String title;
  final bool isClosed;

  const ParticipatedCompanionItem({
    required this.id,
    required this.title,
    required this.isClosed,
  });
}

final myParticipatedCompanionsProvider =
    FutureProvider.autoDispose<List<ParticipatedCompanionItem>>((ref) async {
  final dio = ref.watch(dioProvider);
  final response = await dio.get(
    '/api/v1/companions/my',
    queryParameters: {'type': 'participated'},
  );
  final data = response.data['data'] as Map<String, dynamic>;
  final companions = data['companions'] as List<dynamic>;

  return companions.cast<Map<String, dynamic>>().map((c) {
    return ParticipatedCompanionItem(
      id: c['companionId'] as int,
      title: c['title'] as String? ?? '제목 없음',
      isClosed: (c['status'] as String? ?? '').toUpperCase() == 'CLOSE',
    );
  }).toList();
});

final hasCompanionReviewProvider =
    FutureProvider.autoDispose.family<bool, int>((ref, companionId) async {
  final dio = ref.watch(dioProvider);
  final currentUserId = ref.read(authNotifierProvider.notifier).currentUserId;
  try {
    final response = await dio.get('/api/v1/companions/$companionId/reviews');
    final reviews = response.data['data']['reviews'] as List<dynamic>;
    return reviews.any((review) => review['reviewerId'] == currentUserId);
  } catch (_) {
    return false;
  }
});
