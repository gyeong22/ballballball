import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entity/indoor_landmark_entity.dart';
import '../../domain/entity/indoor_localize_entity.dart';
import '../../domain/entity/indoor_poi_entity.dart';
import '../../domain/entity/indoor_route_entity.dart';

part 'indoor_ar_state.freezed.dart';

@freezed
class IndoorArState with _$IndoorArState {
  const factory IndoorArState.initial() = IndoorArInitial;
  const factory IndoorArState.loading() = IndoorArLoading;
  const factory IndoorArState.loaded({
    IndoorLocalizeEntity? localize,
    IndoorRouteEntity? route,
    int? mapId,
    @Default([]) List<IndoorPoiEntity> pois,
    @Default([]) List<IndoorLandmarkEntity> landmarks,
  }) = IndoorArLoaded;
  const factory IndoorArState.error({
    required String message,
  }) = IndoorArError;
}
