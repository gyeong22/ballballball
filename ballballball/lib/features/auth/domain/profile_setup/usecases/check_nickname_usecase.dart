import '../profile_setup_repository.dart';

class CheckNicknameUseCase {
  final ProfileSetupRepository _repository;

  const CheckNicknameUseCase(this._repository);

  Future<bool> call(String nickname) {
    return _repository.checkNicknameAvailability(nickname);
  }
}
