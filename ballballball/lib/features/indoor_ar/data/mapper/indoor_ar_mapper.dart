import '../dto/indoor_landmarks_response_dto.dart';
import '../dto/indoor_localize_response_dto.dart';
import '../dto/indoor_pois_response_dto.dart';
import '../dto/indoor_route_response_dto.dart';
import '../../domain/entity/indoor_landmark_entity.dart';
import '../../domain/entity/indoor_localize_entity.dart';
import '../../domain/entity/indoor_poi_entity.dart';
import '../../domain/entity/indoor_route_entity.dart';

class IndoorArMapper {
  static const int _maxRenderWaypoints = 10;

  static IndoorLocalizeEntity toLocalizeEntity(IndoorLocalizeResponseDto dto) {
    return IndoorLocalizeEntity(
      status: dto.status,
      best: dto.best == null ? null : _toLocalizeBest(dto.best!),
      candidates: _dedupeCandidates(
        dto.candidates.map(_toLocalizeCandidate).toList(),
      ),
      reason: dto.reason,
    );
  }

  static IndoorRouteEntity toRouteEntity(IndoorRouteResponseDto dto) {
    final rawWaypoints = dto.waypoints
        .map((w) => IndoorWaypointEntity(
              idx: w.idx,
              x: w.x,
              y: w.y,
              kind: w.kind,
            ))
        .toList();
    final limitedWaypoints = _limitWaypoints(rawWaypoints, _maxRenderWaypoints);

    return IndoorRouteEntity(
      routeId: dto.routeId,
      mapId: dto.mapId,
      start: IndoorPointEntity(x: dto.start.x, y: dto.start.y),
      destination: IndoorDestinationEntity(
        poiId: dto.destination.poiId,
        name: dto.destination.name,
        x: dto.destination.x,
        y: dto.destination.y,
      ),
      distanceMeters: dto.distanceMeters,
      polyline: dto.polyline
          .map((p) => IndoorPointEntity(x: p.x, y: p.y))
          .toList(),
      waypoints: limitedWaypoints,
      turns: dto.turns
          .map((t) => IndoorTurnEntity(
                waypointIdx: t.waypointIdx,
                type: t.type,
                angleDeg: t.angleDeg,
              ))
          .toList(),
    );
  }

  static List<IndoorPoiEntity> toPoiEntities(IndoorPoisResponseDto dto) {
    return dto.pois
        .map(
          (p) => IndoorPoiEntity(
            poiId: p.poiId,
            name: p.name,
            category: p.category,
            x: p.x,
            y: p.y,
          ),
        )
        .toList();
  }

  static List<IndoorLandmarkEntity> toLandmarkEntities(
      IndoorLandmarksResponseDto dto) {
    return dto.landmarks
        .map(
          (l) => IndoorLandmarkEntity(
            landmarkId: l.landmarkId,
            canonicalText: l.canonicalText,
            aliases: l.aliases,
            type: l.type,
            imageKey: l.imageKey,
            x: l.x,
            y: l.y,
            yawDeg: l.yawDeg,
            priority: l.priority,
          ),
        )
        .toList();
  }

  static IndoorLocalizeItemEntity _toLocalizeBest(
      IndoorLocalizeBestDto dto) {
    return IndoorLocalizeItemEntity(
      landmarkId: dto.landmarkId,
      imageKey: dto.imageKey,
      canonicalText: dto.canonicalText,
      x: dto.x,
      y: dto.y,
      yawDeg: dto.yawDeg,
      score: dto.score,
    );
  }

  static IndoorLocalizeItemEntity _toLocalizeCandidate(
      IndoorLocalizeCandidateDto dto) {
    return IndoorLocalizeItemEntity(
      landmarkId: dto.landmarkId,
      imageKey: dto.imageKey,
      canonicalText: dto.canonicalText,
      x: dto.x,
      y: dto.y,
      yawDeg: dto.yawDeg,
      score: dto.score,
    );
  }

  static List<IndoorLocalizeItemEntity> _dedupeCandidates(
      List<IndoorLocalizeItemEntity> items) {
    final Map<String, IndoorLocalizeItemEntity> bestByText = {};
    for (final item in items) {
      final key = item.canonicalText.trim().toUpperCase();
      final existing = bestByText[key];
      if (existing == null) {
        bestByText[key] = item;
        continue;
      }
      final existingScore = existing.score ?? 0;
      final nextScore = item.score ?? 0;
      if (nextScore > existingScore) {
        bestByText[key] = item;
      }
    }
    return bestByText.values.toList(growable: false);
  }

  static List<IndoorWaypointEntity> _limitWaypoints(
    List<IndoorWaypointEntity> waypoints,
    int maxCount,
  ) {
    if (waypoints.length <= maxCount) return waypoints;

    final fixed = waypoints
        .where((w) => w.kind != 'PATH')
        .toList(growable: false);
    final paths = waypoints
        .where((w) => w.kind == 'PATH')
        .toList(growable: false);

    final remaining = maxCount - fixed.length;
    if (remaining <= 0) {
      final sortedFixed = [...fixed]..sort((a, b) => a.idx.compareTo(b.idx));
      return sortedFixed.take(maxCount).toList(growable: false);
    }

    final sampledPaths = _sampleEvenly(paths, remaining);
    final merged = [...fixed, ...sampledPaths]
      ..sort((a, b) => a.idx.compareTo(b.idx));
    return merged;
  }

  static List<IndoorWaypointEntity> _sampleEvenly(
    List<IndoorWaypointEntity> items,
    int count,
  ) {
    if (items.length <= count) return items;
    if (count <= 0) return const [];
    if (count == 1) return [items.first];

    final lastIndex = items.length - 1;
    final result = <IndoorWaypointEntity>[];
    for (var i = 0; i < count; i++) {
      final idx = (i * lastIndex) ~/ (count - 1);
      result.add(items[idx]);
    }
    return result;
  }
}
