import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'deep_link_handler.dart';

final deepLinkHandlerProvider = Provider<DeepLinkHandler>((ref) {
  final handler = DeepLinkHandler();
  ref.onDispose(() => handler.dispose());
  return handler;
});

final naverAuthCallbackProvider = StreamProvider<NaverAuthCallback>((ref) {
  final handler = ref.watch(deepLinkHandlerProvider);
  return handler.naverAuthCallbackStream;
});

final kakaoAuthCallbackProvider = StreamProvider<KakaoAuthCallback>((ref) {
  final handler = ref.watch(deepLinkHandlerProvider);
  return handler.kakaoAuthCallbackStream;
});
