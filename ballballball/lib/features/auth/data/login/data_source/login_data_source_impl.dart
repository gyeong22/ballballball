import 'login_data_source.dart';
import '../login_dto.dart';

class LoginDataSourceImpl implements LoginDataSource {
  const LoginDataSourceImpl();

  @override
  Future<LoginDto> loginWithKakao() async {
    // TODO: Implement Kakao login SDK/REST flow.
    throw UnimplementedError('Kakao login not wired yet.');
  }

  @override
  Future<LoginDto> loginWithNaver() async {
    // TODO: Implement Naver login SDK/REST flow.
    throw UnimplementedError('Naver login not wired yet.');
  }
}
