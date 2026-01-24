class CommunityUserDto {
  final int id;
  final String nickname;
  final String? profileImageUrl;

  const CommunityUserDto({
    required this.id,
    required this.nickname,
    this.profileImageUrl,
  });

  factory CommunityUserDto.fromJson(Map<String, dynamic> json) {
    return CommunityUserDto(
      id: json['id'] as int? ?? 0,
      nickname: json['nickname'] as String? ?? '',
      profileImageUrl: json['profileImageUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nickname': nickname,
      'profileImageUrl': profileImageUrl,
    };
  }
}
