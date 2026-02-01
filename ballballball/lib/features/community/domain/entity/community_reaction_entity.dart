class CommunityReactionEntity {
  final int postId;
  final String? myReaction;
  final int viewCount;
  final int likeCount;
  final int commentCount;

  const CommunityReactionEntity({
    required this.postId,
    required this.myReaction,
    required this.viewCount,
    required this.likeCount,
    required this.commentCount,
  });
}
