import 'package:flutter/material.dart';

import '../../../../core/theme/app_color_styles.dart';

class CommunityUserAvatar extends StatelessWidget {
  final String? imageUrl;
  final double radius;

  const CommunityUserAvatar({
    super.key,
    required this.imageUrl,
    this.radius = 18,
  });

  static const String _s3BaseUrl =
      'https://ballball3-s3-bucket.s3.ap-northeast-2.amazonaws.com/';

  String? _resolveImageUrl(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    if (raw.startsWith('http')) return raw;
    if (raw.startsWith('ball3/')) return '$_s3BaseUrl$raw';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final resolvedUrl = _resolveImageUrl(imageUrl);
    final hasImage = resolvedUrl != null && resolvedUrl.isNotEmpty;
    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColorStyles.gray4,
      backgroundImage: hasImage ? NetworkImage(resolvedUrl!) : null,
      child: hasImage
          ? null
          : const Icon(Icons.person_outline, color: AppColorStyles.gray2),
    );
  }
}
