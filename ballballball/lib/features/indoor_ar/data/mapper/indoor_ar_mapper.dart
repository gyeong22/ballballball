import '../dto/indoor_landmarks_response_dto.dart';
import '../dto/indoor_localize_response_dto.dart';
import '../dto/indoor_pois_response_dto.dart';
import '../dto/indoor_route_response_dto.dart';
import '../../domain/entity/indoor_landmark_entity.dart';
import '../../domain/entity/indoor_localize_entity.dart';
import '../../domain/entity/indoor_poi_entity.dart';
import '../../domain/entity/indoor_route_entity.dart';

class IndoorArMapper {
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
      waypoints: rawWaypoints,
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

  // Rendering limits are handled in the AR view. Keep full waypoints here.
}
