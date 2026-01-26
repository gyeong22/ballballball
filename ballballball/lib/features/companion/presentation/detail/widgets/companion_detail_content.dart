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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            companion.content,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
            ),
          ),
          if (companion.tags.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              companion.tags.map((tag) => '#${tag.name}').join(' '),
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ],
        ],
      ),
    );
  }
}