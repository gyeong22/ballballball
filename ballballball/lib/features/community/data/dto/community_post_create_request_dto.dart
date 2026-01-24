class CommunityPostCreateRequestDto {
  final String title;
  final String content;
  final String category;
  final List<String> images;

  const CommunityPostCreateRequestDto({
    required this.title,
    required this.content,
    required this.category,
    required this.images,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'content': content,
      'category': category,
      'images': images,
    };
  }
}
