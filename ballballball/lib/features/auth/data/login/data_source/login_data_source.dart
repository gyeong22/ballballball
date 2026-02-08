import '../../profile_setup/dto/api_response_dto.dart';
import '../dto/kakao_authorize_url_dto.dart';
import '../dto/naver_authorize_url_dto.dart';
import '../dto/login_dto.dart';

abstract interface class LoginDataSource {
  Future<ApiResponseDto<NaverAuthorizeUrlDto>> fetchNaverAuthorizeUrl();
  Future<ApiResponseDto<LoginDto>> loginWithNaver({
    required String code,
    required String state,
  });
  Future<ApiResponseDto<KakaoAuthorizeUrlDto>> fetchKakaoAuthorizeUrl();
  Future<ApiResponseDto<LoginDto>> loginWithKakao({
    required String code,
    required String state,
  });
  Future<ApiResponseDto<LoginDto>> testLogin({required String key});
}
