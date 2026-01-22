class LoginDto {
  final String? accessToken;
  final String? refreshToken;
  final Map<String, dynamic>? user;

  const LoginDto({
    this.accessToken,
    this.refreshToken,
    this.user,
  });

  factory LoginDto.fromJson(Map<String, dynamic> json) {
    return LoginDto(
      accessToken: json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
      user: json['user'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (accessToken != null) 'accessToken': accessToken,
      if (refreshToken != null) 'refreshToken': refreshToken,
      if (user != null) 'user': user,
    };
  }
}
