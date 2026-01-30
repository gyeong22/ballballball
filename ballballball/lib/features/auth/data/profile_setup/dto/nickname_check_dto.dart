class NicknameCheckDto {
  final bool available;

  const NicknameCheckDto({
    required this.available,
  });

  factory NicknameCheckDto.fromJson(Map<String, dynamic> json) {
    return NicknameCheckDto(
      available: json['available'] as bool? ?? false,
    );
  }
}
