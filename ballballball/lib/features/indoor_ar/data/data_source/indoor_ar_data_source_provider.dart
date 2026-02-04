import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/providers/dio_provider.dart';
import 'indoor_ar_data_source.dart';
import 'indoor_ar_data_source_impl.dart';

part 'indoor_ar_data_source_provider.g.dart';

@Riverpod(keepAlive: true)
IndoorArDataSource indoorArDataSource(IndoorArDataSourceRef ref) {
  final dio = ref.watch(dioProvider);
  return IndoorArDataSourceImpl(dio);
}
