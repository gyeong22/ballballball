import 'community_user_entity.dart';

class CommunityCommentEntity {
  final int id;
  final int postId;
  final CommunityUserEntity author;
  final String content;
  final String status;
  final int likeCount;
  final bool isLiked;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? editedAt;

  const CommunityCommentEntity({
    required this.id,
    required this.postId,
    required this.author,
    required this.content,
    required this.status,
    required this.likeCount,
    required this.isLiked,
    required this.createdAt,
    required this.updatedAt,
    this.editedAt,
  });
}
