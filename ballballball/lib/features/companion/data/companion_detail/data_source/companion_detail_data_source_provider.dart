import 'package:riverpod_annotation/riverpod_annotation.dart';
// import '../../../../../core/providers/dio_provider.dart';
import '../../../../../core/providers/dio_provider.dart';
import 'companion_detail_data_source.dart';
// import 'companion_detail_data_source_impl.dart';
import 'companion_detail_data_source_impl.dart';
import 'mock_companion_detail_data_source.dart';

part 'companion_detail_data_source_provider.g.dart';

@Riverpod(keepAlive: true)
CompanionDetailDataSource companionDetailDataSource(
    CompanionDetailDataSourceRef ref,
    ) {
  // 🔥 Mock DataSource 사용
  // return MockCompanionDetailDataSource();

  // 실제 API 사용 시
  final dio = ref.watch(dioProvider);
  return CompanionDetailDataSourceImpl(dio);
}