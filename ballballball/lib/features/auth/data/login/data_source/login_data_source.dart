import '../login_dto.dart';

abstract interface class LoginDataSource {
  Future<LoginDto> fetchLogin(String email, String password);
}
