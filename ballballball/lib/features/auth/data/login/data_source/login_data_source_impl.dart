import 'package:dio/dio.dart';

import '../login_dto.dart';
import 'login_data_source.dart';

class LoginDataSourceImpl implements LoginDataSource {
  final Dio _dio;

  LoginDataSourceImpl(this._dio);

  @override
  Future<LoginDto> fetchLogin(String email, String password) async {
    // TODO: Wire actual endpoint when API spec is ready.
    throw UnimplementedError('Login API not wired yet.');
  }
}
