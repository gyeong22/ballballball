import 'community_user_entity.dart';

class CommunityCommentEntity {
  final int id;
  final int postId;
  final CommunityUserEntity author;
  final String content;
  final int likeCount;
  final bool isLiked;
  final int? parentCommentId;
  final DateTime createdAt;
  final DateTime updatedAt;

  const CommunityCommentEntity({
    required this.id,
    required this.postId,
    required this.author,
    required this.content,
    required this.likeCount,
    required this.isLiked,
    required this.parentCommentId,
    required this.createdAt,
    required this.updatedAt,
  });
}
