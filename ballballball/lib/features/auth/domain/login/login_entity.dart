class LoginEntity {
  final String? accessToken;
  final String? refreshToken;
  final Map<String, dynamic>? user;
  final String? provider;

  const LoginEntity({
    this.accessToken,
    this.refreshToken,
    this.user,
    this.provider,
  });
}
