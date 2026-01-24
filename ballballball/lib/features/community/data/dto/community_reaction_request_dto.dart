class CommunityReactionRequestDto {
  final String type;

  const CommunityReactionRequestDto({
    required this.type,
  });

  Map<String, dynamic> toJson() {
    return {
      'type': type,
    };
  }
}
