import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/data_source/indoor_ar_data_source_provider.dart';
import '../../data/dto/indoor_localize_request_dto.dart';
import '../../data/dto/indoor_route_request_dto.dart';
import '../../data/mapper/indoor_ar_mapper.dart';
import 'indoor_ar_state.dart';

part 'indoor_ar_provider.g.dart';

@riverpod
class IndoorArNotifier extends _$IndoorArNotifier {
  @override
  IndoorArState build() => const IndoorArState.initial();

  Future<void> localize(IndoorLocalizeRequestDto request) async {
    state = const IndoorArState.loading();
    try {
      final dataSource = ref.read(indoorArDataSourceProvider);
      final res = await dataSource.localize(request);
      final localizeEntity = IndoorArMapper.toLocalizeEntity(res);
      state = IndoorArState.loaded(localize: localizeEntity);
    } catch (e) {
      state = IndoorArState.error(message: e.toString());
    }
  }

  Future<void> localizeAndRoute({
    required OcrResultDto ocrResult,
    required int destinationPoiId,
    IndoorLocalizeHintDto? hint,
    int maxCandidates = 3,
    IndoorRouteOptionsDto? options,
  }) async {
    state = const IndoorArState.loading();
    try {
      final dataSource = ref.read(indoorArDataSourceProvider);
      final localizeRes = await dataSource.localize(
        IndoorLocalizeRequestDto(
          mapId: 1,
          ocrResult: ocrResult,
          hint: hint,
          maxCandidates: maxCandidates,
        ),
      );
      final localizeEntity = IndoorArMapper.toLocalizeEntity(localizeRes);

      if (localizeEntity.status != 'SUCCESS' ||
          localizeEntity.best == null) {
        state = IndoorArState.loaded(localize: localizeEntity);
        return;
      }

      final best = localizeEntity.best!;
      final routeRes = await dataSource.createRoute(
        IndoorRouteRequestDto(
          mapId: 1,
          start: IndoorPointDto(x: best.x, y: best.y),
          destinationPoiId: destinationPoiId,
          options: options,
        ),
      );
      final routeEntity = IndoorArMapper.toRouteEntity(routeRes);
      state = IndoorArState.loaded(
        localize: localizeEntity,
        route: routeEntity,
      );
    } catch (e) {
      state = IndoorArState.error(message: e.toString());
    }
  }

  Future<void> createRoute(IndoorRouteRequestDto request) async {
    state = const IndoorArState.loading();
    try {
      final dataSource = ref.read(indoorArDataSourceProvider);
      final res = await dataSource.createRoute(request);
      final routeEntity = IndoorArMapper.toRouteEntity(res);
      state = IndoorArState.loaded(route: routeEntity);
    } catch (e) {
      state = IndoorArState.error(message: e.toString());
    }
  }
}
