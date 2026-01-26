// lib/features/companion/presentation/companion_detail/widgets/companion_detail_header.dart

import 'package:flutter/material.dart';

import '../../../domain/detail/entity/companion_detail_entity.dart';


class CompanionDetailHeader extends StatelessWidget {
  final CompanionDetailEntity companion;

  const CompanionDetailHeader({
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
          _buildCategoryBadge(),
          const SizedBox(height: 8),
          Text(
            companion.title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _formatDate(companion.createdAt),
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _getCategoryColor().withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: _getCategoryColor()),
      ),
      child: Text(
        _getCategoryText(),
        style: TextStyle(
          color: _getCategoryColor(),
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Color _getCategoryColor() {
    switch (companion.category) {
      case 'MOVE':
        return Colors.blue;
      case 'WATCH':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  String _getCategoryText() {
    switch (companion.category) {
      case 'MOVE':
        return '이동';
      case 'WATCH':
        return '관람';
      default:
        return companion.category;
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 1) {
      return '방금 전';
    } else if (diff.inHours < 1) {
      return '${diff.inMinutes}분 전';
    } else if (diff.inDays < 1) {
      return '${diff.inHours}시간 전';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}일 전';
    } else {
      return '${date.year}.${date.month.toString().padLeft(2, '0')}.${date.day.toString().padLeft(2, '0')}';
    }
  }
}