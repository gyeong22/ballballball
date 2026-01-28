// lib/features/companion/data/companion_detail/companion_detail_repository_provider.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../domain/detail/repository/companion_detail_repository.dart';
import '../data_source/companion_detail_data_source_provider.dart';
import 'companion_detail_repository_impl.dart';

part 'companion_detail_repository_provider.g.dart';

@riverpod
CompanionDetailRepository companionDetailRepository(
    CompanionDetailRepositoryRef ref,
    ) {
  final dataSource = ref.watch(companionDetailDataSourceProvider);
  return CompanionDetailRepositoryImpl(dataSource);
}