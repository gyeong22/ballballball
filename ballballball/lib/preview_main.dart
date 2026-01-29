// 홈 위젯 프리뷰 실행 파일
//
// 실행 방법:
// flutter run -t lib/preview_main.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'features/home/shared/widgets/widgets_preview_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: PreviewApp(),
    ),
  );
}

class PreviewApp extends StatelessWidget {
  const PreviewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BallBallBall - Widget Preview',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomeWidgetsPreviewScreen(),
    );
  }
}
