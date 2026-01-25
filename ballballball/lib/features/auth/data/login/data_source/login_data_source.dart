import '../login_dto.dart';

abstract interface class LoginDataSource {
  Future<LoginDto> loginWithKakao();
  Future<String> fetchNaverAuthorizeUrl();
  Future<LoginDto> loginWithNaver({
    required String code,
    required String state,
  });
}
