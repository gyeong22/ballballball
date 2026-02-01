import 'dart:convert';

class AuthState {
  final String? accessToken;
  final String? refreshToken;
  final int? userId;

  const AuthState({
    this.accessToken,
    this.refreshToken,
    this.userId,
  });

  bool get isLoggedIn => accessToken != null && accessToken!.isNotEmpty;

  /// JWT 토큰에서 사용자 ID 추출
  static int? parseUserIdFromToken(String? token) {
    if (token == null || token.isEmpty) return null;

    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;

      final payload = parts[1];
      // Base64 패딩 추가
      final normalized = base64Url.normalize(payload);
      final decoded = utf8.decode(base64Url.decode(normalized));
      final Map<String, dynamic> data = json.decode(decoded);

      // subject(sub) 또는 userId 필드에서 추출
      final sub = data['sub'];
      if (sub != null) {
        return int.tryParse(sub.toString());
      }
      return data['userId'] as int?;
    } catch (e) {
      return null;
    }
  }

  /// 토큰에서 userId를 추출한 새 AuthState 생성
  AuthState withParsedUserId() {
    if (userId != null) return this;
    final parsedUserId = parseUserIdFromToken(accessToken);
    return AuthState(
      accessToken: accessToken,
      refreshToken: refreshToken,
      userId: parsedUserId,
    );
  }
}
