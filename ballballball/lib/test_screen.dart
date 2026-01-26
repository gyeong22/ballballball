// lib/main.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'features/companion/presentation/companion_list/companion_list_screen.dart';

void main() {
  runApp(
    const ProviderScope(  // ✅ Riverpod 필수!
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BallBallBall',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const CompanionListScreen(),  // ✅ 동행 목록 화면
    );
  }
}