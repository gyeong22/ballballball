import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'chat_data_source.dart';
import 'mock_chat_data_source.dart';

part 'chat_data_source_provider.g.dart';

@riverpod
ChatDataSource chatDataSource(ChatDataSourceRef ref) {
  // TODO: 실제 API 연동 시 ChatDataSourceImpl로 교체
  return MockChatDataSource();
}
