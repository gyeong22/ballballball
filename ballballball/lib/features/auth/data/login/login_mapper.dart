import '../../domain/login/login_entity.dart';
import 'login_dto.dart';
class LoginMapper {
  const LoginMapper._();

  static LoginEntity toEntity(LoginDto dto) {
    return LoginEntity(
      accessToken: dto.accessToken,
      refreshToken: dto.refreshToken,
      user: dto.user,
      provider: dto.provider,
      isNewUser: dto.isNewUser,
    );
  }
}