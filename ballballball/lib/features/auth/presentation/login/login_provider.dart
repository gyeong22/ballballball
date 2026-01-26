import 'package:riverpod/riverpod.dart';

import '../../data/login/data_source/login_data_source.dart';
import '../../data/login/data_source/mock_login_data_source.dart';
import '../../data/login/login_repository_impl.dart';
import '../../domain/login/login_entity.dart';
import '../../domain/login/login_repository.dart';
import '../../domain/login/usecases/login_usecase.dart';
import '../../../../core/auth/auth_provider.dart';
import 'login_state.dart';

final loginDataSourceProvider = AutoDisposeProvider<LoginDataSource>((ref) {
  return MockLoginDataSource();
});

final loginRepositoryProvider = AutoDisposeProvider<LoginRepository>((ref) {
  return LoginRepositoryImpl(ref.watch(loginDataSourceProvider));
});

final loginUseCaseProvider = AutoDisposeProvider<LoginUseCase>((ref) {
  return LoginUseCase(ref.watch(loginRepositoryProvider));
});

final loginNotifierProvider =
AutoDisposeNotifierProvider<LoginNotifier, LoginState>(
  LoginNotifier.new,
);

class LoginNotifier extends AutoDisposeNotifier<LoginState> {
  @override
  LoginState build() {
    return const LoginState();
  }

  Future<LoginEntity?> loginWithKakao() async {
    return _run(() => ref.read(loginUseCaseProvider).loginWithKakao());
  }

  Future<String?> fetchNaverAuthorizeUrl() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final url = await ref.read(loginUseCaseProvider).fetchNaverAuthorizeUrl();
      state = state.copyWith(isLoading: false);
      return url;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return null;
    }
  }

  Future<LoginEntity?> loginWithNaver({
    required String code,
    required String state,
  }) async {
    return _run(
          () => ref.read(loginUseCaseProvider).loginWithNaver(
        code: code,
        state: state,
      ),
    );
  }

  Future<LoginEntity?> _run(
      Future<LoginEntity> Function() action,
      ) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final result = await action();
      final accessToken = result.accessToken;
      final refreshToken = result.refreshToken;
      if (accessToken != null && accessToken.isNotEmpty) {
        await ref.read(authNotifierProvider.notifier).setTokens(
          accessToken: accessToken,
          refreshToken: refreshToken,
        );
      }
      state = state.copyWith(isLoading: false, result: result);
      return result;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return null;
    }
  }
}
