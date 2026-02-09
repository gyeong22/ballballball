import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repository/user_repository_provider.dart';
import '../../domain/entity/user_entity.dart';
import 'menu_state.dart';

part 'menu_provider.g.dart';

@riverpod
class MenuNotifier extends _$MenuNotifier {
  @override
  MenuState build() {
    // 초기 로드
    _loadUserProfile();
    return const MenuState.loading();
  }

  Future<void> _loadUserProfile() async {
    try {
      final repository = ref.read(userRepositoryProvider);
      final user = await repository.fetchMyProfile();
      state = MenuState.loaded(user);
    } catch (e) {
      state = MenuState.error(e.toString());
    }
  }

  Future<void> refresh() async {
    state = const MenuState.loading();
    await _loadUserProfile();
  }
}

/// 사용자 프로필 정보 Provider (간단한 데이터 접근용)
@riverpod
Future<UserEntity> userProfile(UserProfileRef ref) async {
  final repository = ref.watch(userRepositoryProvider);
  return repository.fetchMyProfile();
}

/// 다른 유저 프로필 정보 Provider
final userProfileByIdProvider =
    FutureProvider.autoDispose.family<UserEntity, int>((ref, userId) async {
  final repository = ref.watch(userRepositoryProvider);
  return repository.fetchUserProfile(userId);
});
