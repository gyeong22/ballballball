class LoginEntity {
  final String? accessToken;
  final String? refreshToken;
  final bool? isNewUser;
  final bool? signupCompleted;
  final Map<String, dynamic>? user;
  final String? provider;

  const LoginEntity({
    this.accessToken,
    this.refreshToken,
    this.isNewUser,
    this.signupCompleted,
    this.user,
    this.provider,
  });
}
