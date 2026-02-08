import '../login_entity.dart';
import '../login_repository.dart';

class TestLoginUseCase {
  final LoginRepository _repository;

  const TestLoginUseCase(this._repository);

  Future<LoginEntity> call({required String key}) {
    return _repository.testLogin(key: key);
  }
}
