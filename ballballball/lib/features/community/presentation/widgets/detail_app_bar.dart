import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';

class DetailAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DetailAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(92);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.circular(7),
      ),
      child: SizedBox(
        height: 56,
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, size: 20),
              color: AppColorStyles.black,
              onPressed: () => Navigator.of(context).pop(),
            ),
            const Expanded(child: SizedBox()),
            const SizedBox(width: 48),
          ],
        ),
      ),
    );
  }
}
