import '../login_dto.dart';
import 'login_data_source.dart';
class MockLoginDataSource implements LoginDataSource {
  @override
  Future<LoginDto> loginWithKakao() async {
    return const LoginDto(
      accessToken: 'mock_kakao_access',
      refreshToken: 'mock_kakao_refresh',
      provider: 'kakao',
      isNewUser: true,
      user: <String, dynamic>{
        'id': 2,
        'email': 'kakao@example.com',
        'name': 'Kakao User',
      },
    );
  }

  @override
  Future<LoginDto> loginWithNaver() async {
    return const LoginDto(
      accessToken: 'mock_naver_access',
      refreshToken: 'mock_naver_refresh',
      provider: 'naver',
      isNewUser: true,
      user: <String, dynamic>{
        'id': 3,
        'email': 'naver@example.com',
        'name': 'Naver User',
      },
    );
  }
}