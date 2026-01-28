import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../domain/repository/application_repository.dart';
import '../data_source/application_data_source_provider.dart';
import 'application_repository_impl.dart';

part 'application_repository_provider.g.dart';

@riverpod
ApplicationRepository applicationRepository(ApplicationRepositoryRef ref) {
  final dataSource = ref.watch(applicationDataSourceProvider);
  return ApplicationRepositoryImpl(dataSource);
}
