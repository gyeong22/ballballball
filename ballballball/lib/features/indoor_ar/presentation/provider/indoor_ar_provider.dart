import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/data_source/indoor_ar_data_source_provider.dart';
import '../../data/dto/indoor_localize_request_dto.dart';
import '../../data/dto/indoor_route_request_dto.dart';
import '../../data/mapper/indoor_ar_mapper.dart';
import '../../domain/entity/indoor_landmark_entity.dart';
import '../../domain/entity/indoor_localize_entity.dart';
import '../../domain/entity/indoor_poi_entity.dart';
import '../../domain/entity/indoor_route_entity.dart';
import 'indoor_ar_state.dart';

part 'indoor_ar_provider.g.dart';

@riverpod
class IndoorArNotifier extends _$IndoorArNotifier {
  @override
  IndoorArState build() => const IndoorArState.initial();

  IndoorArState _mergeLoaded({
    IndoorLocalizeEntity? localize,
    IndoorRouteEntity? route,
    List<IndoorPoiEntity>? pois,
    List<IndoorLandmarkEntity>? landmarks,
    int? mapId,
  }) {
    final prev = state;
    if (prev is IndoorArLoaded) {
      return IndoorArState.loaded(
        localize: localize ?? prev.localize,
        route: route ?? prev.route,
        mapId: mapId ?? prev.mapId,
        pois: pois ?? prev.pois,
        landmarks: landmarks ?? prev.landmarks,
      );
    }
    return IndoorArState.loaded(
      localize: localize,
      route: route,
      mapId: mapId,
      pois: pois ?? const [],
      landmarks: landmarks ?? const [],
    );
  }

  Future<void> fetchPois({required int mapId, String? category}) async {
    if (state is! IndoorArLoaded) {
      state = const IndoorArState.loading();
    }
    try {
      final dataSource = ref.read(indoorArDataSourceProvider);
      final res = await dataSource.getPois(mapId, category: category);
      final pois = IndoorArMapper.toPoiEntities(res);
      state = _mergeLoaded(pois: pois, mapId: res.mapId);
    } catch (e) {
      if (state is IndoorArLoaded) {
        return;
      }
      state = IndoorArState.error(message: e.toString());
    }
  }

  Future<void> fetchLandmarks({
    required int mapId,
    String? type,
    String? q,
    int? limit,
    int? offset,
  }) async {
    if (state is! IndoorArLoaded) {
      state = const IndoorArState.loading();
    }
    try {
      final dataSource = ref.read(indoorArDataSourceProvider);
      final res = await dataSource.getLandmarks(
        mapId,
        type: type,
        q: q,
        limit: limit,
        offset: offset,
      );
      final landmarks = IndoorArMapper.toLandmarkEntities(res);
      state = _mergeLoaded(landmarks: landmarks, mapId: res.mapId);
    } catch (e) {
      if (state is IndoorArLoaded) {
        return;
      }
      state = IndoorArState.error(message: e.toString());
    }
  }

  Future<void> localize(IndoorLocalizeRequestDto request) async {
    state = const IndoorArState.loading();
    try {
      debugPrint('[IndoorAR] localize request=${request.toJson()}');
      final dataSource = ref.read(indoorArDataSourceProvider);
      final res = await dataSource.localize(request);
      debugPrint('[IndoorAR] localize response=${res.toJson()}');
      final localizeEntity = IndoorArMapper.toLocalizeEntity(res);
      state = _mergeLoaded(localize: localizeEntity);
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
      debugPrint('[IndoorAR] localize request=${IndoorLocalizeRequestDto(mapId: 1, ocrResult: ocrResult, hint: hint, maxCandidates: maxCandidates).toJson()}');
      final localizeRes = await dataSource.localize(
        IndoorLocalizeRequestDto(
          mapId: 1,
          ocrResult: ocrResult,
          hint: hint,
          maxCandidates: maxCandidates,
        ),
      );
      debugPrint('[IndoorAR] localize response=${localizeRes.toJson()}');
      final localizeEntity = IndoorArMapper.toLocalizeEntity(localizeRes);

      if (localizeEntity.status != 'SUCCESS' ||
          localizeEntity.best == null) {
        state = _mergeLoaded(localize: localizeEntity);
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
      state = _mergeLoaded(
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
      state = _mergeLoaded(route: routeEntity);
    } catch (e) {
      state = IndoorArState.error(message: e.toString());
    }
  }
}
