import '../../domain/login/login_entity.dart';
import 'dto/login_dto.dart';

class LoginMapper {
  const LoginMapper._();

  static LoginEntity toEntity(LoginDto dto) {
    return LoginEntity(
      accessToken: dto.accessToken,
      refreshToken: dto.refreshToken,
      isNewUser: dto.isNewUser,
      signupCompleted: dto.signupCompleted,
      user: dto.user,
      provider: dto.provider,
    );
  }
}
