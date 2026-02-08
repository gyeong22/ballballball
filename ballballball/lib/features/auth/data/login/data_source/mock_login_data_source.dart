import '../../profile_setup/dto/api_response_dto.dart';
import '../dto/kakao_authorize_url_dto.dart';
import '../dto/naver_authorize_url_dto.dart';
import 'login_data_source.dart';
import '../dto/login_dto.dart';

class MockLoginDataSource implements LoginDataSource {
  @override
  Future<ApiResponseDto<NaverAuthorizeUrlDto>> fetchNaverAuthorizeUrl() async {
    return ApiResponseDto(
      success: true,
      code: 'SUCCESS',
      message: '네이버 로그인 URL 발급',
      data: const NaverAuthorizeUrlDto(
        loginUrl:
            'https://nid.naver.com/oauth2.0/authorize?response_type=code&client_id=mock',
      ),
    );
  }

  @override
  Future<ApiResponseDto<LoginDto>> loginWithNaver({
    required String code,
    required String state,
  }) async {
    return ApiResponseDto(
      success: true,
      code: 'SUCCESS',
      message: '로그인 처리 완료',
      data: const LoginDto(
        accessToken: 'mock_naver_access',
        refreshToken: 'mock_naver_refresh',
        provider: 'naver',
        isNewUser: true,
        signupCompleted: false,
      ),
    );
  }

  @override
  Future<ApiResponseDto<KakaoAuthorizeUrlDto>> fetchKakaoAuthorizeUrl() async {
    return ApiResponseDto(
      success: true,
      code: 'SUCCESS',
      message: '카카오 로그인 URL 발급',
      data: const KakaoAuthorizeUrlDto(
        loginUrl:
            'https://kauth.kakao.com/oauth/authorize?response_type=code&client_id=mock',
      ),
    );
  }

  @override
  Future<ApiResponseDto<LoginDto>> loginWithKakao({
    required String code,
    required String state,
  }) async {
    return ApiResponseDto(
      success: true,
      code: 'SUCCESS',
      message: '로그인 처리 완료',
      data: const LoginDto(
        accessToken: 'mock_kakao_access',
        refreshToken: 'mock_kakao_refresh',
        provider: 'kakao',
        isNewUser: true,
        signupCompleted: false,
      ),
    );
  }

  @override
  Future<ApiResponseDto<LoginDto>> testLogin({required String key}) async {
    return ApiResponseDto(
      success: true,
      code: 'SUCCESS',
      message: '테스트 로그인 완료',
      data: const LoginDto(
        accessToken: 'mock_test_access',
        refreshToken: 'mock_test_refresh',
        provider: 'test',
        isNewUser: false,
        signupCompleted: true,
      ),
    );
  }
}
