class CommunityPostUpdateEntity {
  final int? categoryId;
  final String? title;
  final String? content;
  final List<String>? images;

  const CommunityPostUpdateEntity({
    this.categoryId,
    this.title,
    this.content,
    this.images,
  });
}
