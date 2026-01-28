import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/login/login_entity.dart';

part 'login_state.freezed.dart';

@freezed
class LoginState with _$LoginState {
  /// 초기 상태
  const factory LoginState.initial() = _Initial;

  /// 로딩 중
  const factory LoginState.loading() = _Loading;

  /// 로그인 성공
  const factory LoginState.success({
    required LoginEntity result,
  }) = _Success;

  /// 에러 발생
  const factory LoginState.error({
    required String message,
  }) = _Error;
}
