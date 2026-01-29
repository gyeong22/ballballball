import 'package:flutter/material.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../shared/widgets/buttons/outline_button.dart';

class ConfirmDeleteDialog extends StatelessWidget {
  const ConfirmDeleteDialog({super.key});

  static Future<bool> show(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => const ConfirmDeleteDialog(),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '정말 삭제하시겠습니까?',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColorStyles.black,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            '삭제된 데이터는 복구할 수 없습니다.',
            style: TextStyle(
              fontSize: 14,
              color: AppColorStyles.gray2,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          OutlineButton(
            text: '취소',
            onPressed: () => Navigator.of(context).pop(false),
          ),
          const SizedBox(height: 12),
          OutlineButton(
            text: '삭제',
            borderColor: AppColorStyles.warning,
            textColor: AppColorStyles.warning,
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
  }
}
