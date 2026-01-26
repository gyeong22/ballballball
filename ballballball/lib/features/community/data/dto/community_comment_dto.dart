import 'community_user_dto.dart';

class CommunityCommentDto {
  final int id;
  final int postId;
  final CommunityUserDto author;
  final String content;
  final int likeCount;
  final bool isLiked;
  final int? parentCommentId;
  final String createdAt;
  final String updatedAt;

  const CommunityCommentDto({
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

  factory CommunityCommentDto.fromJson(Map<String, dynamic> json) {
    return CommunityCommentDto(
      id: json['id'] as int? ?? 0,
      postId: json['postId'] as int? ?? 0,
      author: CommunityUserDto.fromJson(
        json['author'] as Map<String, dynamic>? ?? const {},
      ),
      content: json['content'] as String? ?? '',
      likeCount: json['likeCount'] as int? ?? 0,
      isLiked: json['isLiked'] as bool? ?? false,
      parentCommentId: json['parentCommentId'] as int?,
      createdAt: json['createdAt'] as String? ?? '',
      updatedAt: json['updatedAt'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'postId': postId,
      'author': author.toJson(),
      'content': content,
      'likeCount': likeCount,
      'isLiked': isLiked,
      'parentCommentId': parentCommentId,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}
