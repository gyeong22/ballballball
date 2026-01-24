class CommunityCommentCreateRequestDto {
  final String content;
  final int? parentCommentId;

  const CommunityCommentCreateRequestDto({
    required this.content,
    this.parentCommentId,
  });

  Map<String, dynamic> toJson() {
    return {
      'content': content,
      if (parentCommentId != null) 'parentCommentId': parentCommentId,
    };
  }
}
