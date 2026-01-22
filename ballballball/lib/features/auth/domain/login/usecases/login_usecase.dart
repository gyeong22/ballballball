import '../login_entity.dart';
import '../login_repository.dart';

class LoginUseCase {
  final LoginRepository _repository;

  const LoginUseCase(this._repository);

  Future<LoginEntity> call({
    required String email,
    required String password,
  }) {
    return _repository.login(email: email, password: password);
  }
}
