import '../../domain/login/login_entity.dart';
import '../../domain/login/login_repository.dart';
import 'data_source/login_data_source.dart';
import 'login_mapper.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginDataSource _dataSource;

  const LoginRepositoryImpl(this._dataSource);

  @override
  Future<LoginEntity> login({
    required String email,
    required String password,
  }) async {
    final dto = await _dataSource.fetchLogin(email, password);
    return LoginMapper.toEntity(dto);
  }
}
