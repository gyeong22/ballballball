import 'login_data_source.dart';
import '../login_dto.dart';

class MockLoginDataSource implements LoginDataSource {
  @override
  Future<LoginDto> loginWithKakao() async {
    return const LoginDto(
      accessToken: 'mock_kakao_access',
      refreshToken: 'mock_kakao_refresh',
      provider: 'kakao',
      isNewUser: false,
      signupCompleted: true,
      user: <String, dynamic>{
        'id': 2,
        'email': 'kakao@example.com',
        'name': 'Kakao User',
      },
    );
  }

  @override
  Future<String> fetchNaverAuthorizeUrl() async {
    return 'https://nid.naver.com/oauth2.0/authorize?response_type=code&client_id=mock';
  }

  @override
  Future<LoginDto> loginWithNaver({
    required String code,
    required String state,
  }) async {
    return const LoginDto(
      accessToken: 'mock_naver_access',
      refreshToken: 'mock_naver_refresh',
      provider: 'naver',
      isNewUser: true,
      signupCompleted: false,
      user: <String, dynamic>{
        'id': 3,
        'email': 'naver@example.com',
        'name': 'Naver User',
      },
    );
  }
}
