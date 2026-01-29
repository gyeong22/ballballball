class CommunityPostCreateEntity {
  final String title;
  final String content;
  final String category;
  final List<String> images;

  const CommunityPostCreateEntity({
    required this.title,
    required this.content,
    required this.category,
    required this.images,
  });
}
