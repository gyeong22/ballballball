class IndoorRouteEntity {
  const IndoorRouteEntity({
    required this.routeId,
    required this.mapId,
    required this.start,
    required this.destination,
    required this.distanceMeters,
    this.polyline = const [],
    this.waypoints = const [],
    this.turns = const [],
  });

  final String routeId;
  final int mapId;
  final IndoorPointEntity start;
  final IndoorDestinationEntity destination;
  final double distanceMeters;
  final List<IndoorPointEntity> polyline;
  final List<IndoorWaypointEntity> waypoints;
  final List<IndoorTurnEntity> turns;
}

class IndoorPointEntity {
  const IndoorPointEntity({required this.x, required this.y});
  final double x;
  final double y;
}

class IndoorDestinationEntity {
  const IndoorDestinationEntity({
    required this.poiId,
    required this.name,
    required this.x,
    required this.y,
  });

  final int poiId;
  final String name;
  final double x;
  final double y;
}

class IndoorWaypointEntity {
  const IndoorWaypointEntity({
    required this.idx,
    required this.x,
    required this.y,
    required this.kind,
  });

  final int idx;
  final double x;
  final double y;
  final String kind;
}

class IndoorTurnEntity {
  const IndoorTurnEntity({
    required this.waypointIdx,
    required this.type,
    required this.angleDeg,
  });

  final int waypointIdx;
  final String type;
  final double angleDeg;
}
