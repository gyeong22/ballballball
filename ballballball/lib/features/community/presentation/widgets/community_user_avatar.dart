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

  @override
  Widget build(BuildContext context) {
    final hasImage = imageUrl != null && imageUrl!.isNotEmpty;
    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColorStyles.gray4,
      backgroundImage: hasImage ? NetworkImage(imageUrl!) : null,
      child: hasImage
          ? null
          : const Icon(Icons.person_outline, color: AppColorStyles.gray2),
    );
  }
}
