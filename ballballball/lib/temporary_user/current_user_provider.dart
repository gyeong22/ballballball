// lib/features/temporary_user/current_user_provider.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'current_user_provider.g.dart';

class CurrentUser {
  final String id;
  final String? nickname;  // 추가 (선택)
  final String? email;     // 추가 (선택)

  const CurrentUser({
    required this.id,
    this.nickname,
    this.email,
  });
}

@riverpod
CurrentUser? currentUser(CurrentUserRef ref) {
  // 임시 Mock 사용자
  // TODO: AuthProvider 생기면 여기만 바꾸면 됨
  return const CurrentUser(
    id: '999',  // ✅ Mock DataSource와 동일하게
    nickname: '야구러버',
    email: 'test@example.com',
  );
}