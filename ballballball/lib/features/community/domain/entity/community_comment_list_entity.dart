import 'community_comment_entity.dart';

class CommunityCommentListEntity {
  final List<CommunityCommentEntity> comments;
  final String? nextCursor;
  final bool hasMore;

  const CommunityCommentListEntity({
    required this.comments,
    required this.nextCursor,
    required this.hasMore,
  });
}
