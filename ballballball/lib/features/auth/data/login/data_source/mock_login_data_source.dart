import '../login_dto.dart';
import 'login_data_source.dart';

class MockLoginDataSource implements LoginDataSource {
  @override
  Future<LoginDto> fetchLogin(String email, String password) async {
    return LoginDto(
      accessToken: 'mock_access_token',
      refreshToken: 'mock_refresh_token',
      user: <String, dynamic>{
        'id': 1,
        'email': email,
        'name': 'Mock User',
      },
    );
  }
}
