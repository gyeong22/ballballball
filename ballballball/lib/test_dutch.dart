import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/auth/auth_provider.dart';
import 'features/auth/presentation/login/login_screen.dart';
import 'features/dutchpay/presentation/dutchpay_list/dutchpay_list_screen.dart';

void main() {
  runApp(const ProviderScope(child: DutchTestApp()));
}

class DutchTestApp extends ConsumerWidget {
  const DutchTestApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authAsync = ref.watch(authNotifierProvider);
    final isLoggedIn = authAsync.valueOrNull?.isLoggedIn ?? false;

    return MaterialApp(
      title: '더치페이 테스트',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: isLoggedIn
          ? const DutchpayListScreen(companionId: 1, roomId: 1) // 테스트용 companionId/roomId
          : const _LoginWrapper(),
    );
  }
}

class _LoginWrapper extends StatelessWidget {
  const _LoginWrapper();

  @override
  Widget build(BuildContext context) {
    return Navigator(
      onGenerateRoute: (_) => MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
    );
  }
}
