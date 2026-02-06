import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';

class MenuItemTile extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const MenuItemTile({
    super.key,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'Pretendard',
                fontWeight: FontWeight.w400,
                fontSize: 20,
                color: AppColorStyles.black,
              ),
            ),
            const Spacer(),
            if (onTap != null)
              const Icon(
                Icons.chevron_right,
                color: Color(0xFF7F7F7F),
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}
