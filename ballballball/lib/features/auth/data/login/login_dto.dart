class LoginDto {
  final String? accessToken;
  final String? refreshToken;
  final bool? isNewUser;
  final bool? signupCompleted;
  final Map<String, dynamic>? user;
  final String? provider;

  const LoginDto({
    this.accessToken,
    this.refreshToken,
    this.isNewUser,
    this.signupCompleted,
    this.user,
    this.provider,
  });

  factory LoginDto.fromJson(Map<String, dynamic> json) {
    return LoginDto(
      accessToken: json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
      isNewUser: json['isNewUser'] as bool?,
      signupCompleted: json['signupCompleted'] as bool?,
      user: json['user'] as Map<String, dynamic>?,
      provider: json['provider'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (accessToken != null) 'accessToken': accessToken,
      if (refreshToken != null) 'refreshToken': refreshToken,
      if (isNewUser != null) 'isNewUser': isNewUser,
      if (signupCompleted != null) 'signupCompleted': signupCompleted,
      if (user != null) 'user': user,
      if (provider != null) 'provider': provider,
    };
  }
}
