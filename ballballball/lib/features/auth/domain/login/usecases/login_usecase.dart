import '../login_entity.dart';
import '../login_repository.dart';

class LoginUseCase {
  final LoginRepository _repository;

  const LoginUseCase(this._repository);

  Future<LoginEntity> loginWithKakao() {
    return _repository.loginWithKakao();
  }

  Future<String> fetchNaverAuthorizeUrl() {
    return _repository.fetchNaverAuthorizeUrl();
  }

  Future<LoginEntity> loginWithNaver({
    required String code,
    required String state,
  }) {
    return _repository.loginWithNaver(code: code, state: state);
  }
}
