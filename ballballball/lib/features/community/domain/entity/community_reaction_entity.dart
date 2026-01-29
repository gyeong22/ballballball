class CommunityReactionEntity {
  final bool reacted;
  final String? reactionType;
  final int likeCount;
  final int dislikeCount;

  const CommunityReactionEntity({
    required this.reacted,
    required this.reactionType,
    required this.likeCount,
    required this.dislikeCount,
  });
}
