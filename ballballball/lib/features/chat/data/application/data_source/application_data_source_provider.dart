import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../core/providers/dio_provider.dart';
import 'application_data_source.dart';
import 'application_data_source_impl.dart';
import 'mock_application_data_source.dart';

part 'application_data_source_provider.g.dart';

@riverpod
ApplicationDataSource applicationDataSource(ApplicationDataSourceRef ref) {
  // TODO: 실제 API 연동 시 ApplicationDataSourceImpl로 교체
  final dio = ref.watch(dioProvider);
  return ApplicationDataSourceImpl(dio);
  // return MockApplicationDataSource();
}
