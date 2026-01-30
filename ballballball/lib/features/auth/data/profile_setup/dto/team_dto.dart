class TeamDto {
  final int teamId;
  final String name;
  final String code;

  const TeamDto({
    required this.teamId,
    required this.name,
    required this.code,
  });

  factory TeamDto.fromJson(Map<String, dynamic> json) {
    return TeamDto(
      teamId: (json['teamId'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      code: json['code'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'teamId': teamId,
      'name': name,
      'code': code,
    };
  }
}
