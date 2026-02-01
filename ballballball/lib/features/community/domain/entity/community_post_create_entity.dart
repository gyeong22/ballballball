class CommunityPostCreateEntity {
  final int categoryId;
  final String title;
  final String content;
  final List<String>? images;

  const CommunityPostCreateEntity({
    required this.categoryId,
    required this.title,
    required this.content,
    this.images,
  });
}
