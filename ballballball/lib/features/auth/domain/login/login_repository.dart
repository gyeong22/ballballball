import 'login_entity.dart';

abstract interface class LoginRepository {
  Future<String> fetchNaverAuthorizeUrl();
  Future<LoginEntity> loginWithNaver({
    required String code,
    required String state,
  });
  Future<String> fetchKakaoAuthorizeUrl();
  Future<LoginEntity> loginWithKakao({
    required String code,
    required String state,
  });
  Future<LoginEntity> testLogin({required String key});
}
