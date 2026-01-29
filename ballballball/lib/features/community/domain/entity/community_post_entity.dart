import 'community_user_entity.dart';

class CommunityPostEntity {
  final int id;
  final String title;
  final String content;
  final String category;
  final List<String> images;
  final CommunityUserEntity author;
  final int viewCount;
  final int commentCount;
  final int likeCount;
  final int dislikeCount;
  final String? myReaction;
  final DateTime createdAt;
  final DateTime updatedAt;

  const CommunityPostEntity({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
    required this.images,
    required this.author,
    required this.viewCount,
    required this.commentCount,
    required this.likeCount,
    required this.dislikeCount,
    required this.myReaction,
    required this.createdAt,
    required this.updatedAt,
  });
}
