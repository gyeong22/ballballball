import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/dio_provider.dart';
import '../../data/data_source/dutchpay_data_source.dart';
import '../../data/data_source/dutchpay_data_source_impl.dart';
import '../../data/data_source/mock_dutchpay_data_source.dart';
import '../../data/dutchpay_repository_impl.dart';
import '../../domain/repository/dutchpay_repository.dart';
import 'dutchpay_list_state.dart';

part 'dutchpay_list_provider.g.dart';

/// 실제 API 사용 여부 (false면 Mock 사용)
const bool _useRealApi = true;

/// DataSource Provider
@Riverpod(keepAlive: true)
DutchpayDataSource dutchpayDataSource(DutchpayDataSourceRef ref) {
  if (_useRealApi) {
    return DutchpayDataSourceImpl(ref.watch(dioProvider));
  }
  return MockDutchpayDataSource();
}

/// Repository Provider
@riverpod
DutchpayRepository dutchpayRepository(DutchpayRepositoryRef ref) {
  return DutchpayRepositoryImpl(ref.watch(dutchpayDataSourceProvider));
}

/// 더치페이 목록 Notifier
@riverpod
class DutchpayListNotifier extends _$DutchpayListNotifier {
  @override
  DutchpayListState build() {
    return const DutchpayListState();
  }

  Future<void> loadDutchpays({bool refresh = false}) async {
    if (!refresh && state.isLoading) return;

    state = state.copyWith(
      isLoading: true,
      errorMessage: null,
    );

    try {
      final result = await ref
          .read(dutchpayRepositoryProvider)
          .fetchDutchpayList();

      state = state.copyWith(
        isLoading: false,
        isInitialized: true,
        dutchpays: result,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isInitialized: true,
        errorMessage: e.toString(),
      );
    }
  }
}
