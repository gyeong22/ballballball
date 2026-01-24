import 'community_user_dto.dart';

class CommunityPostDto {
  final int id;
  final String title;
  final String content;
  final String category;
  final List<String> images;
  final CommunityUserDto author;
  final int viewCount;
  final int commentCount;
  final int likeCount;
  final int dislikeCount;
  final String? myReaction;
  final String createdAt;
  final String updatedAt;

  const CommunityPostDto({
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

  factory CommunityPostDto.fromJson(Map<String, dynamic> json) {
    return CommunityPostDto(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
      category: json['category'] as String? ?? '',
      images: (json['images'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          const [],
      author: CommunityUserDto.fromJson(
        json['author'] as Map<String, dynamic>? ?? const {},
      ),
      viewCount: json['viewCount'] as int? ?? 0,
      commentCount: json['commentCount'] as int? ?? 0,
      likeCount: json['likeCount'] as int? ?? 0,
      dislikeCount: json['dislikeCount'] as int? ?? 0,
      myReaction: json['myReaction'] as String?,
      createdAt: json['createdAt'] as String? ?? '',
      updatedAt: json['updatedAt'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'category': category,
      'images': images,
      'author': author.toJson(),
      'viewCount': viewCount,
      'commentCount': commentCount,
      'likeCount': likeCount,
      'dislikeCount': dislikeCount,
      'myReaction': myReaction,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}
