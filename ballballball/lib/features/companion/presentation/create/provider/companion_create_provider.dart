import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/companion_list/data_source/companion_repository_provider.dart';
import '../../../domain/companion_list/companion_category.dart';
import '../../../domain/companion_list/companion_list_entity.dart';
import '../../../domain/companion_list/companion_status.dart';
import '../../../../../temporary_user/current_user_provider.dart';
import '../state/companion_create_state.dart';

part 'companion_create_provider.g.dart';

/// 동행 글 작성 Notifier
@riverpod
class CompanionCreateNotifier extends _$CompanionCreateNotifier {
  @override
  CompanionCreateState build() {
    return const CompanionCreateState.initial();
  }

  /// 동행 글 작성 제출
  Future<bool> submit({
    required String title,
    required String content,
    required CompanionCategory category,
    required int maxParticipants,
    List<String> tagNames = const [],
  }) async {
    // 이미 제출 중이면 무시
    final isSubmitting = state.maybeWhen(
      submitting: () => true,
      orElse: () => false,
    );
    if (isSubmitting) return false;

    state = const CompanionCreateState.submitting();

    try {
      final repository = ref.read(companionRepositoryProvider);
      final currentUser = ref.read(currentUserProvider);

      if (currentUser == null) {
        state = const CompanionCreateState.error(message: '로그인이 필요합니다');
        return false;
      }

      // 태그 이름 정리
      final cleanedTagNames = tagNames
          .where((t) => t.trim().isNotEmpty)
          .map((t) => t.trim())
          .toList();

      // 동행 엔티티 생성
      final companion = CompanionEntity(
        id: 0, // 서버에서 생성
        title: title,
        content: content,
        tagNames: cleanedTagNames,
        currentParticipants: 1, // 작성자 포함
        maxParticipants: maxParticipants,
        profileImg: '', // 서버에서 설정
        userId: currentUser.id,
        username: currentUser.nickname ?? '익명',
        ageGroup: '', // 서버에서 설정
        gender: '', // 서버에서 설정
        status: CompanionStatus.open,
      );

      final companionId = await repository.createCompanion(
        companion,
        category: category,
      );

      state = CompanionCreateState.success(companionId: companionId);
      return true;
    } catch (e) {
      state = CompanionCreateState.error(message: e.toString());
      return false;
    }
  }

  /// 동행 글 수정 제출
  Future<bool> update({
    required int companionId,
    required String title,
    required String content,
    required CompanionCategory category,
    required int maxParticipants,
    List<String> tagNames = const [],
  }) async {
    // 이미 제출 중이면 무시
    final isSubmitting = state.maybeWhen(
      submitting: () => true,
      orElse: () => false,
    );
    if (isSubmitting) return false;

    state = const CompanionCreateState.submitting();

    try {
      final repository = ref.read(companionRepositoryProvider);
      final currentUser = ref.read(currentUserProvider);

      if (currentUser == null) {
        state = const CompanionCreateState.error(message: '로그인이 필요합니다');
        return false;
      }

      // 태그 이름 정리
      final cleanedTagNames = tagNames
          .where((t) => t.trim().isNotEmpty)
          .map((t) => t.trim())
          .toList();

      // 동행 엔티티 생성
      final companion = CompanionEntity(
        id: companionId,
        title: title,
        content: content,
        tagNames: cleanedTagNames,
        currentParticipants: 0,
        maxParticipants: maxParticipants,
        profileImg: '',
        userId: currentUser.id,
        username: currentUser.nickname ?? '익명',
        ageGroup: '',
        gender: '',
        status: CompanionStatus.open,
      );

      await repository.updateCompanion(
        companionId,
        companion,
        category: category,
      );

      state = CompanionCreateState.success(companionId: companionId);
      return true;
    } catch (e) {
      state = CompanionCreateState.error(message: e.toString());
      return false;
    }
  }

  /// 상태 초기화
  void reset() {
    state = const CompanionCreateState.initial();
  }
}
