class CommunityPostUpdateRequestDto {
  final String? title;
  final String? content;
  final String? category;
  final List<String>? images;

  const CommunityPostUpdateRequestDto({
    this.title,
    this.content,
    this.category,
    this.images,
  });

  Map<String, dynamic> toJson() {
    return {
      if (title != null) 'title': title,
      if (content != null) 'content': content,
      if (category != null) 'category': category,
      if (images != null) 'images': images,
    };
  }
}
