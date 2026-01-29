import 'community_user_entity.dart';

class CommunityPostEntity {
  final int id;
  final String title;
  final String content;
  final String category;
  final int categoryId;
  final List<String> images;
  final CommunityUserEntity author;
  final int viewCount;
  final int commentCount;
  final int likeCount;
  final String? myReaction;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  const CommunityPostEntity({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
    required this.categoryId,
    required this.images,
    required this.author,
    required this.viewCount,
    required this.commentCount,
    required this.likeCount,
    required this.myReaction,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });
}
