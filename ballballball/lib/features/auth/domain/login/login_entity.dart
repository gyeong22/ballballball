class LoginEntity {
  final String? accessToken;
  final String? refreshToken;
  final Map<String, dynamic>? user;

  const LoginEntity({
    this.accessToken,
    this.refreshToken,
    this.user,
  });
}
