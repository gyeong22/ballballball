import '../login_entity.dart';
import '../login_repository.dart';

class LoginWithNaverUseCase {
  final LoginRepository _repository;

  const LoginWithNaverUseCase(this._repository);

  Future<LoginEntity> call({
    required String code,
    required String state,
  }) {
    return _repository.loginWithNaver(code: code, state: state);
  }
}
