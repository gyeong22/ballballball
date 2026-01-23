import '../login_entity.dart';
import '../login_repository.dart';

class LoginUseCase {
  final LoginRepository _repository;

  const LoginUseCase(this._repository);

  Future<LoginEntity> loginWithKakao() {
    return _repository.loginWithKakao();
  }

  Future<LoginEntity> loginWithNaver() {
    return _repository.loginWithNaver();
  }
}
