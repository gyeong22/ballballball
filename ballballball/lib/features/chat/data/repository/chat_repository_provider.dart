import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/repository/chat_repository.dart';
import '../data_source/chat_data_source_provider.dart';
import 'chat_repository_impl.dart';

part 'chat_repository_provider.g.dart';

@riverpod
ChatRepository chatRepository(ChatRepositoryRef ref) {
  final dataSource = ref.watch(chatDataSourceProvider);
  return ChatRepositoryImpl(dataSource);
}
