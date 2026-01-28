import '../login_repository.dart';

class FetchKakaoUrlUseCase {
  final LoginRepository _repository;

  const FetchKakaoUrlUseCase(this._repository);

  Future<String> call() {
    return _repository.fetchKakaoAuthorizeUrl();
  }
}
