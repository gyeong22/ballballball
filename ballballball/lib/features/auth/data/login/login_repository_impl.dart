import '../../domain/login/login_entity.dart';
import '../../domain/login/login_repository.dart';
import 'data_source/login_data_source.dart';
import 'login_mapper.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginDataSource _dataSource;

  const LoginRepositoryImpl(this._dataSource);

  @override
  Future<String> fetchNaverAuthorizeUrl() async {
    final response = await _dataSource.fetchNaverAuthorizeUrl();
    return response.data.loginUrl;
  }

  @override
  Future<LoginEntity> loginWithNaver({
    required String code,
    required String state,
  }) async {
    final response =
        await _dataSource.loginWithNaver(code: code, state: state);
    return LoginMapper.toEntity(response.data);
  }

  @override
  Future<String> fetchKakaoAuthorizeUrl() async {
    final response = await _dataSource.fetchKakaoAuthorizeUrl();
    return response.data.loginUrl;
  }

  @override
  Future<LoginEntity> loginWithKakao({
    required String code,
    required String state,
  }) async {
    final response =
        await _dataSource.loginWithKakao(code: code, state: state);
    return LoginMapper.toEntity(response.data);
  }

  @override
  Future<LoginEntity> testLogin({required String key}) async {
    final response = await _dataSource.testLogin(key: key);
    return LoginMapper.toEntity(response.data);
  }
}
