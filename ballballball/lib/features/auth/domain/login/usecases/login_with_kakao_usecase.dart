import '../login_entity.dart';
import '../login_repository.dart';

class LoginWithKakaoUseCase {
  final LoginRepository _repository;

  const LoginWithKakaoUseCase(this._repository);

  Future<LoginEntity> call({
    required String code,
    required String state,
  }) {
    return _repository.loginWithKakao(code: code, state: state);
  }
}
