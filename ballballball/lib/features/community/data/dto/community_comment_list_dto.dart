import 'community_comment_dto.dart';

class CommunityCommentListDto {
  final List<CommunityCommentDto> items;
  final String? nextCursor;
  final bool hasMore;

  const CommunityCommentListDto({
    required this.items,
    required this.nextCursor,
    required this.hasMore,
  });

  factory CommunityCommentListDto.fromJson(Map<String, dynamic> json) {
    final items = (json['items'] as List<dynamic>?)
            ?.map((item) => CommunityCommentDto.fromJson(
                  item as Map<String, dynamic>? ?? const {},
                ))
            .toList() ??
        const [];
    return CommunityCommentListDto(
      items: items,
      nextCursor: json['nextCursor'] as String?,
      hasMore: json['hasMore'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((item) => item.toJson()).toList(),
      'nextCursor': nextCursor,
      'hasMore': hasMore,
    };
  }
}
