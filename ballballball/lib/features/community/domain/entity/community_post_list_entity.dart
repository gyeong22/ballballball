import 'community_post_entity.dart';

class CommunityPostListEntity {
  final List<CommunityPostEntity> posts;
  final int? nextCursor;
  final bool hasMore;

  const CommunityPostListEntity({
    required this.posts,
    required this.nextCursor,
    required this.hasMore,
  });
}
