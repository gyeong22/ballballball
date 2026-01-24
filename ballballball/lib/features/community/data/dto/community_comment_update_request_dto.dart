class CommunityCommentUpdateRequestDto {
  final String content;

  const CommunityCommentUpdateRequestDto({
    required this.content,
  });

  Map<String, dynamic> toJson() {
    return {
      'content': content,
    };
  }
}
