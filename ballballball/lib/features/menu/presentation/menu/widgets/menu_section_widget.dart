import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';

class MenuSectionWidget extends StatelessWidget {
  final String title;
  final List<MenuItemData> items;

  const MenuSectionWidget({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 섹션 타이틀
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              title,
              style: const TextStyle(
                fontFamily: 'Pretendard',
                fontWeight: FontWeight.w700,
                fontSize: 20,
                color: AppColorStyles.black,
              ),
            ),
          ),
          // 메뉴 아이템들
          ...items.map((item) => _MenuItem(item: item)),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final MenuItemData item;

  const _MenuItem({required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: item.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Text(
              item.title,
              style: const TextStyle(
                fontFamily: 'Pretendard',
                fontWeight: FontWeight.w400,
                fontSize: 20,
                color: AppColorStyles.black,
              ),
            ),
            const Spacer(),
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

class MenuItemData {
  final String title;
  final VoidCallback? onTap;

  const MenuItemData({
    required this.title,
    this.onTap,
  });
}
