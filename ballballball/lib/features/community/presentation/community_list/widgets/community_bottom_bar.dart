import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';

class CommunityBottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;

  const CommunityBottomBar({
    super.key,
    this.currentIndex = 2,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final items = <IconData>[
      Icons.home_filled,
      Icons.groups_outlined,
      Icons.receipt_long_outlined,
      Icons.confirmation_num_outlined,
      Icons.menu,
    ];

    return SafeArea(
      top: false,
      child: Container(
        height: 65,
        padding: const EdgeInsets.symmetric(horizontal: 40),
        decoration: BoxDecoration(
          color: AppColorStyles.white,
          border: Border.all(color: const Color(0xFFEAEAEA)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(items.length, (index) {
            final isSelected = index == currentIndex;
            return IconButton(
              iconSize: 24,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 24, height: 24),
              icon: Icon(
                items[index],
                color: isSelected
                    ? AppColorStyles.gray1
                    : const Color(0xFFCECECE),
              ),
              onPressed: () => onTap?.call(index),
            );
          }),
        ),
      ),
    );
  }
}
