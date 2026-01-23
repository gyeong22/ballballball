import 'package:riverpod/riverpod.dart';

import '../../data/login/data_source/mock_login_data_source.dart';
import '../../data/login/data_source/login_data_source.dart';
import '../../data/login/login_repository_impl.dart';
import '../../domain/login/login_entity.dart';
import '../../domain/login/login_repository.dart';
import '../../domain/login/usecases/login_usecase.dart';
import 'login_state.dart';

final loginDataSourceProvider = Provider<LoginDataSource>((ref) {
  return MockLoginDataSource();
  // TODO: Replace with LoginDataSourceImpl when SDK is ready.
});

final loginRepositoryProvider = Provider<LoginRepository>((ref) {
  return LoginRepositoryImpl(ref.watch(loginDataSourceProvider));
});

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  return LoginUseCase(ref.watch(loginRepositoryProvider));
});

final loginNotifierProvider = NotifierProvider<LoginNotifier, LoginState>(
  LoginNotifier.new,
);

class LoginNotifier extends Notifier<LoginState> {
  @override
  LoginState build() {
    return const LoginState();
  }

  Future<LoginEntity?> loginWithKakao() async {
    return _run(() => ref.read(loginUseCaseProvider).loginWithKakao());
  }

  Future<LoginEntity?> loginWithNaver() async {
    return _run(() => ref.read(loginUseCaseProvider).loginWithNaver());
  }

  Future<LoginEntity?> _run(
      Future<LoginEntity> Function() action,
      ) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final result = await action();
      state = state.copyWith(isLoading: false, result: result);
      return result;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return null;
    }
  }
}
