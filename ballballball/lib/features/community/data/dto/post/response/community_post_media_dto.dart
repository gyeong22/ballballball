class CommunityPostMediaDto {
  final int mediaId;
  final String type;
  final String url;

  const CommunityPostMediaDto({
    this.mediaId = 0,
    this.type = '',
    this.url = '',
  });

  factory CommunityPostMediaDto.fromJson(Map<String, dynamic> json) {
    return CommunityPostMediaDto(
      mediaId: (json['mediaId'] as num?)?.toInt() ?? 0,
      type: json['type'] as String? ?? '',
      url: json['url'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'mediaId': mediaId,
      'type': type,
      'url': url,
    };
  }
}
