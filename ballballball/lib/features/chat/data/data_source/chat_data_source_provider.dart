import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/auth/auth_provider.dart';
import '../../../../core/providers/dio_provider.dart';
import 'chat_data_source.dart';
import 'chat_data_source_impl.dart';

part 'chat_data_source_provider.g.dart';

@riverpod
ChatDataSource chatDataSource(ChatDataSourceRef ref) {
  final dio = ref.watch(dioProvider);
  final authNotifier = ref.read(authNotifierProvider.notifier);

  return ChatDataSourceImpl(
    dio,
    () => authNotifier.currentUserId ?? 0,
  );
}
