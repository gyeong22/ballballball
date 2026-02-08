import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthTokens {
  final String? accessToken;
  final String? refreshToken;

  const AuthTokens({
    this.accessToken,
    this.refreshToken,
  });
}

class AuthStorage {
  static const _accessTokenKey = 'auth_access_token';
  static const _refreshTokenKey = 'auth_refresh_token';
  static const _signupCompletedKey = 'auth_signup_completed';

  final FlutterSecureStorage _storage;

  const AuthStorage(this._storage);

  Future<AuthTokens> readTokens() async {
    final accessToken = await _storage.read(key: _accessTokenKey);
    final refreshToken = await _storage.read(key: _refreshTokenKey);
    return AuthTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }

  Future<void> saveTokens({
    required String? accessToken,
    required String? refreshToken,
  }) async {
    if (accessToken == null || accessToken.isEmpty) {
      await _storage.delete(key: _accessTokenKey);
    } else {
      await _storage.write(key: _accessTokenKey, value: accessToken);
    }

    if (refreshToken == null || refreshToken.isEmpty) {
      await _storage.delete(key: _refreshTokenKey);
    } else {
      await _storage.write(key: _refreshTokenKey, value: refreshToken);
    }
  }

  Future<bool?> readSignupCompleted() async {
    final value = await _storage.read(key: _signupCompletedKey);
    if (value == null) return null;
    return value == 'true';
  }

  Future<void> saveSignupCompleted(bool value) async {
    await _storage.write(key: _signupCompletedKey, value: value.toString());
  }

  Future<void> clearTokens() async {
    await _storage.delete(key: _accessTokenKey);
    await _storage.delete(key: _refreshTokenKey);
    await _storage.delete(key: _signupCompletedKey);
  }
}
