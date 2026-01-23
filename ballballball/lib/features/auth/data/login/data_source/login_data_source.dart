import '../login_dto.dart';

abstract interface class LoginDataSource {
  Future<LoginDto> loginWithKakao();
  Future<LoginDto> loginWithNaver();
}
