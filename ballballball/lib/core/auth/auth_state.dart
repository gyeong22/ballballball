class AuthState {
  final String? accessToken;
  final String? refreshToken;

  const AuthState({
    this.accessToken,
    this.refreshToken,
  });

  bool get isLoggedIn => accessToken != null && accessToken!.isNotEmpty;
}
