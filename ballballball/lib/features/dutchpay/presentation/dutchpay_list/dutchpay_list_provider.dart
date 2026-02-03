import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/dio_provider.dart';
import '../../data/data_source/dutchpay_data_source.dart';
import '../../data/data_source/dutchpay_data_source_impl.dart';
import '../../data/data_source/mock_dutchpay_data_source.dart';
import '../../data/dutchpay_repository_impl.dart';
import '../../domain/entity/dutchpay_summary_entity.dart';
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

  Future<void> loadDutchpays({
    bool refresh = false,
    int? companionId,
  }) async {
    if (!refresh && state.isLoading) return;

    state = state.copyWith(
      isLoading: true,
      errorMessage: null,
    );

    try {
      final result = await ref
          .read(dutchpayRepositoryProvider)
          .fetchDutchpayList();

      final filtered = companionId == null
          ? result
          : await _filterByCompanionId(result, companionId);

      final sorted = [...filtered]
        ..sort((a, b) => _parseCreatedAt(b.createdAt).compareTo(_parseCreatedAt(a.createdAt)));

      state = state.copyWith(
        isLoading: false,
        isInitialized: true,
        dutchpays: sorted,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isInitialized: true,
        errorMessage: e.toString(),
      );
    }
  }

  Future<List<DutchpaySummaryEntity>> _filterByCompanionId(
    List<DutchpaySummaryEntity> list,
    int companionId,
  ) async {
    if (list.isEmpty) return list;

    final repo = ref.read(dutchpayRepositoryProvider);
    final matches = await Future.wait(list.map((summary) async {
      try {
        final detail =
            await repo.fetchDutchpayDetail(dutchpayId: summary.dutchpayId);
        return detail.companionId == companionId ? summary : null;
      } catch (_) {
        return null;
      }
    }));

    return matches.whereType<DutchpaySummaryEntity>().toList();
  }

  DateTime _parseCreatedAt(String value) {
    return DateTime.tryParse(value) ?? DateTime.fromMillisecondsSinceEpoch(0);
  }
}
