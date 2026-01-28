import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../domain/companion_list/companion_list_repository.dart';
import '../companion_list_repository_impl.dart';
import 'companion_data_source_provider.dart';

part 'companion_repository_provider.g.dart';

/// 동행 Repository Provider
@riverpod
CompanionRepository companionRepository(CompanionRepositoryRef ref) {
  final dataSource = ref.watch(companionDataSourceProvider);
  return CompanionRepositoryImpl(dataSource);
}