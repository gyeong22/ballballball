import 'community_post_dto.dart';

class CommunityPostListDto {
  final List<CommunityPostDto> items;
  final String? nextCursor;
  final bool hasMore;

  const CommunityPostListDto({
    required this.items,
    required this.nextCursor,
    required this.hasMore,
  });

  factory CommunityPostListDto.fromJson(Map<String, dynamic> json) {
    final items = (json['items'] as List<dynamic>?)
            ?.map((item) => CommunityPostDto.fromJson(
                  item as Map<String, dynamic>? ?? const {},
                ))
            .toList() ??
        const [];
    return CommunityPostListDto(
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
