class IndoorLandmarkEntity {
  const IndoorLandmarkEntity({
    required this.landmarkId,
    required this.canonicalText,
    this.aliases = const [],
    required this.type,
    this.imageKey,
    required this.x,
    required this.y,
    this.yawDeg,
    this.priority = 0,
  });

  final int landmarkId;
  final String canonicalText;
  final List<String> aliases;
  final String type;
  final String? imageKey;
  final double x;
  final double y;
  final double? yawDeg;
  final int priority;
}
