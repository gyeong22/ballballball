import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/dio_provider.dart';
import 'user_data_source.dart';
import 'user_data_source_impl.dart';

part 'user_data_source_provider.g.dart';

@Riverpod(keepAlive: true)
UserDataSource userDataSource(UserDataSourceRef ref) {
  final dio = ref.watch(dioProvider);
  return UserDataSourceImpl(dio);
}
