import 'dart:convert';

class AuthState {
  final String? accessToken;
  final String? refreshToken;
  final int? userId;
  final bool companionSurveyCompleted;

  const AuthState({
    this.accessToken,
    this.refreshToken,
    this.userId,
    this.companionSurveyCompleted = false,
  });

  bool get isLoggedIn => accessToken != null && accessToken!.isNotEmpty;

  /// JWT 토큰에서 페이로드 파싱
  static Map<String, dynamic>? parseTokenPayload(String? token) {
    if (token == null || token.isEmpty) return null;

    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;

      final payload = parts[1];
      // Base64 패딩 추가
      final normalized = base64Url.normalize(payload);
      final decoded = utf8.decode(base64Url.decode(normalized));
      return json.decode(decoded) as Map<String, dynamic>;
    } catch (e) {
      return null;
    }
  }

  /// JWT 토큰에서 사용자 ID 추출
  static int? parseUserIdFromToken(String? token) {
    final data = parseTokenPayload(token);
    if (data == null) return null;

    // subject(sub) 또는 userId 필드에서 추출
    final sub = data['sub'];
    if (sub != null) {
      return int.tryParse(sub.toString());
    }
    return data['userId'] as int?;
  }

  /// JWT 토큰에서 companionSurveyCompleted 추출
  static bool parseCompanionSurveyCompleted(String? token) {
    final data = parseTokenPayload(token);
    if (data == null) return false;
    return data['companionSurveyCompleted'] == true;
  }

  /// 토큰에서 정보를 추출한 새 AuthState 생성
  AuthState withParsedUserId() {
    final parsedUserId = parseUserIdFromToken(accessToken);
    final surveyCompleted = parseCompanionSurveyCompleted(accessToken);
    return AuthState(
      accessToken: accessToken,
      refreshToken: refreshToken,
      userId: parsedUserId,
      companionSurveyCompleted: surveyCompleted,
    );
  }
}
