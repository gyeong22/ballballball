class IndoorLocalizeEntity {
  const IndoorLocalizeEntity({
    required this.status,
    this.best,
    this.candidates = const [],
    this.reason,
  });

  final String status;
  final IndoorLocalizeItemEntity? best;
  final List<IndoorLocalizeItemEntity> candidates;
  final String? reason;
}

class IndoorLocalizeItemEntity {
  const IndoorLocalizeItemEntity({
    required this.landmarkId,
    this.imageKey,
    required this.canonicalText,
    required this.x,
    required this.y,
    this.yawDeg,
    this.score,
  });

  final int landmarkId;
  final String? imageKey;
  final String canonicalText;
  final double x;
  final double y;
  final double? yawDeg;
  final double? score;
}
