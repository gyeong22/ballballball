import '../../domain/login/login_entity.dart';
import '../../domain/login/login_repository.dart';
import 'data_source/login_data_source.dart';
import 'login_mapper.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginDataSource _dataSource;

  const LoginRepositoryImpl(this._dataSource);

  @override
  Future<LoginEntity> loginWithKakao() async {
    final dto = await _dataSource.loginWithKakao();
    return LoginMapper.toEntity(dto);
  }

  @override
  Future<String> fetchNaverAuthorizeUrl() {
    return _dataSource.fetchNaverAuthorizeUrl();
  }

  @override
  Future<LoginEntity> loginWithNaver({
    required String code,
    required String state,
  }) async {
    final dto = await _dataSource.loginWithNaver(code: code, state: state);
    return LoginMapper.toEntity(dto);
  }
}
