import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';

class PostOwnerActions extends StatelessWidget {
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const PostOwnerActions({
    super.key,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        TextButton(
          onPressed: onEdit,
          style: TextButton.styleFrom(
            foregroundColor: AppColorStyles.gray2,
          ),
          child: const Text('수정'),
        ),
        TextButton(
          onPressed: onDelete,
          style: TextButton.styleFrom(
            foregroundColor: AppColorStyles.warning,
          ),
          child: const Text('삭제'),
        ),
      ],
    );
  }
}
