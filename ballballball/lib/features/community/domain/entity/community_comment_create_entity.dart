class CommunityCommentCreateEntity {
  final String content;
  final int? parentCommentId;

  const CommunityCommentCreateEntity({
    required this.content,
    this.parentCommentId,
  });
}
