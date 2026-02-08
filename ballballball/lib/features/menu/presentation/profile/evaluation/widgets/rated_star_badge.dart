import 'package:flutter/material.dart';

import '../../../../../../core/theme/app_fonts.dart';

class RatedStarBadge extends StatelessWidget {
  final int rating;

  const RatedStarBadge({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.star_rounded,
          size: 18,
          color: Color(0xFFFFD700),
        ),
        const SizedBox(width: 2),
        Text(
          '$rating',
          style: PretendardTextStyle.bold(
            fontSize: 14,
            color: const Color(0xFFFFD700),
          ),
        ),
      ],
    );
  }
}
