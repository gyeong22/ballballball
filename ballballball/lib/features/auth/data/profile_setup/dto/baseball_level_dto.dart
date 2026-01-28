class BaseballLevelDto {
  final String code;
  final String label;

  const BaseballLevelDto({
    required this.code,
    required this.label,
  });

  factory BaseballLevelDto.fromJson(Map<String, dynamic> json) {
    return BaseballLevelDto(
      code: json['code'] as String? ?? '',
      label: json['label'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'label': label,
    };
  }
}
