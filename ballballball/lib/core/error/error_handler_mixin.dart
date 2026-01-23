
import 'package:flutter/material.dart';
import 'failures.dart';
import 'error_mapper.dart';

/// Screen에서 에러를 처리하기 위한 Mixin
mixin ErrorHandlerMixin {
  /// Failure를 SnackBar로 표시
  void showErrorSnackBar(BuildContext context, Failure failure) {
    if (!context.mounted) return;

    final message = ErrorMapper.getDisplayMessage(failure);
    final backgroundColor = _getBackgroundColor(failure);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: '확인',
          textColor: Colors.white,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );

    // Unauthorized 에러 시 추가 처리 (예: 로그아웃)
    failure.whenOrNull(
      unauthorized: (message, code) {
        _handleUnauthorized(context);
      },
    );
  }

  /// Failure 타입별 배경색
  Color _getBackgroundColor(Failure failure) {
    return failure.when(
      network: (_, __) => Colors.orange,
      unauthorized: (_, __) => Colors.red,
      forbidden: (_, __) => Colors.red,
      notFound: (_, __) => Colors.orange,
      validation: (_, __, ___) => Colors.amber,
      server: (_, __) => Colors.red,
      timeout: (_, __) => Colors.orange,
      business: (_, __) => Colors.blue,
      unknown: (_, __) => Colors.grey,
    );
  }

  /// 인증 실패 처리
  void _handleUnauthorized(BuildContext context) {
    // TODO: 로그아웃 처리 또는 로그인 화면으로 이동
    // 예시:
    // ref.read(authProvider.notifier).logout();
    // Navigator.of(context).pushReplacementNamed('/login');

    print('🔒 인증 실패: 로그인이 필요합니다');
  }
}