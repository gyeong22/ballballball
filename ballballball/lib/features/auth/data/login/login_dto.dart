class LoginDto {
  final String? accessToken;
  final String? refreshToken;
  final Map<String, dynamic>? user;
  final String? provider;
  final bool? isNewUser;

  const LoginDto({
    this.accessToken,
    this.refreshToken,
    this.user,
    this.provider,
    this.isNewUser,
  });

  factory LoginDto.fromJson(Map<String, dynamic> json) {
    return LoginDto(
      accessToken: json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
      user: json['user'] as Map<String, dynamic>?,
      provider: json['provider'] as String?,
      isNewUser: json['isNewUser'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (accessToken != null) 'accessToken': accessToken,
      if (refreshToken != null) 'refreshToken': refreshToken,
      if (user != null) 'user': user,
      if (provider != null) 'provider': provider,
      if (isNewUser != null) 'isNewUser': isNewUser,
    };
  }
}
