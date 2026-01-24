class CommunityReactionDto {
  final bool reacted;
  final String? reactionType;
  final int likeCount;
  final int dislikeCount;

  const CommunityReactionDto({
    required this.reacted,
    required this.reactionType,
    required this.likeCount,
    required this.dislikeCount,
  });

  factory CommunityReactionDto.fromJson(Map<String, dynamic> json) {
    return CommunityReactionDto(
      reacted: json['reacted'] as bool? ?? false,
      reactionType: json['reactionType'] as String?,
      likeCount: json['likeCount'] as int? ?? 0,
      dislikeCount: json['dislikeCount'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'reacted': reacted,
      'reactionType': reactionType,
      'likeCount': likeCount,
      'dislikeCount': dislikeCount,
    };
  }
}
