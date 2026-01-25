import 'login_entity.dart';

abstract class LoginRepository {
  Future<LoginEntity> loginWithKakao();
  Future<String> fetchNaverAuthorizeUrl();
  Future<LoginEntity> loginWithNaver({
    required String code,
    required String state,
  });
}
