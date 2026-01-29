// lib/features/temporary_user/current_user_provider.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/auth/auth_provider.dart';

part 'current_user_provider.g.dart';

class CurrentUser {
  final String id;
  final String? nickname;
  final String? email;
  final bool isVerified;

  const CurrentUser({
    required this.id,
    this.nickname,
    this.email,
    required this.isVerified,
  });
}

@riverpod
CurrentUser? currentUser(CurrentUserRef ref) {
  // 1. AuthNotifier의 상태를 지켜봅니다 (AsyncValue 형태)
  final authAsync = ref.watch(authNotifierProvider);

  // 2. 데이터가 로드된 상태인지 확인합니다.
  return authAsync.when(
    data: (authState) {
      // 토큰이 없으면 로그인 안 한 상태
      if (authState.accessToken == null || authState.userId == null) {
        return null;
      }

      // 3. AuthState에 이미 파싱된 userId(int)가 있으므로 이를 사용합니다.
      return CurrentUser(
        id: authState.userId.toString(), // String으로 변환해서 전달
        nickname: '야구러버', // 나중에 서버에서 프로필 정보 받아오면 연결
        email: 'test@example.com',
        isVerified: true,
      );
    },
    loading: () => null, // 로딩 중에는 임시로 null
    error: (_, __) => null,
  );
}