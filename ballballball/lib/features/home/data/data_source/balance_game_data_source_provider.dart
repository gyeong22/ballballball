import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/providers/dio_provider.dart';
import 'balance_game_data_source.dart';
import 'balance_game_data_source_impl.dart';

part 'balance_game_data_source_provider.g.dart';

/// 밸런스 게임 DataSource Provider
@Riverpod(keepAlive: true)
BalanceGameDataSource balanceGameDataSource(BalanceGameDataSourceRef ref) {
  final dio = ref.watch(dioProvider);
  return BalanceGameDataSourceImpl(dio);
}
