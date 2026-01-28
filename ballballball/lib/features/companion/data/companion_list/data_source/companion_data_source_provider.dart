import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'companion_data_source.dart';
import 'mock_companion_data_source.dart';
import 'companion_data_source_impl.dart';
import '../../../../../core/providers/dio_provider.dart';


part 'companion_data_source_provider.g.dart';

/// 동행 DataSource Provider
/// Mock과 실제 API를 쉽게 전환할 수 있습니다.
// @Riverpod(keepAlive: true)//  Mock 사용 시 keepAlive 필수!
@Riverpod(keepAlive: true)
CompanionDataSource companionDataSource(CompanionDataSourceRef ref) {
  // 실제 API 사용
  final dio = ref.watch(dioProvider);
  return CompanionDataSourceImpl(dio);

  // Mock 사용 (개발/테스트 시)
  // return MockCompanionDataSource();
}