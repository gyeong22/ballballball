import 'package:flutter/material.dart';

import '../../../domain/detail/entity/companion_detail_entity.dart';


class CompanionDetailContent extends StatelessWidget {
  final CompanionDetailEntity companion;

  const CompanionDetailContent({
    super.key,
    required this.companion,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Text(
        companion.content,
        style: const TextStyle(
          fontSize: 16,
          height: 1.5,
        ),
      ),
    );
  }
}