import '../login_repository.dart';

class FetchNaverUrlUseCase {
  final LoginRepository _repository;

  const FetchNaverUrlUseCase(this._repository);

  Future<String> call() {
    return _repository.fetchNaverAuthorizeUrl();
  }
}
