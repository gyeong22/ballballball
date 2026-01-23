class LoginEntity {
  final String? accessToken;
  final String? refreshToken;
  final Map<String, dynamic>? user;
  final String? provider;
  final bool? isNewUser;

  const LoginEntity({
    this.accessToken,
    this.refreshToken,
    this.user,
    this.provider,
    this.isNewUser,
  });
}
