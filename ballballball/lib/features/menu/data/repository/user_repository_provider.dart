import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/repository/user_repository.dart';
import '../data_source/user_data_source_provider.dart';
import 'user_repository_impl.dart';

part 'user_repository_provider.g.dart';

@riverpod
UserRepository userRepository(UserRepositoryRef ref) {
  final dataSource = ref.watch(userDataSourceProvider);
  return UserRepositoryImpl(dataSource);
}
