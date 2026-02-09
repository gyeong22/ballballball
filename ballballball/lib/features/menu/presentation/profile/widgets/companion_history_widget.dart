import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';

/// 동행기록 위젯
class CompanionHistoryWidget extends StatelessWidget {
  final int totalCount;
  final List<CompanionHistoryItem> items;
  final VoidCallback? onTap;
  final bool showError;
  final bool hideEmptyMessage;

  const CompanionHistoryWidget({
    super.key,
    required this.totalCount,
    required this.items,
    this.onTap,
    this.showError = false,
    this.hideEmptyMessage = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 헤더
        InkWell(
          onTap: onTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Text(
                    '동행기록',
                    style: TextStyle(
                      fontFamily: 'KBO Dia Gothic',
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                      color: AppColorStyles.black,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '$totalCount',
                    style: const TextStyle(
                      fontFamily: 'KBO Dia Gothic',
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                      color: AppColorStyles.black,
                    ),
                  ),
                ],
              ),
              if (onTap != null)
                const Icon(
                  Icons.chevron_right,
                  color: Color(0xFF7F7F7F),
                  size: 20,
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        // 아이템 리스트
        if (showError)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: Text(
                '동행 기록을 가져오지 못했습니다.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color(0xFF7F7F7F),
                ),
              ),
            ),
          )
        else if (items.isEmpty && !hideEmptyMessage)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: Text(
                '동행 기록이 존재하지 않습니다.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color(0xFF7F7F7F),
                ),
              ),
            ),
          )
        else if (items.isNotEmpty)
          ...items.map((item) => _HistoryItem(item: item)),
      ],
    );
  }
}

class _HistoryItem extends StatelessWidget {
  final CompanionHistoryItem item;

  const _HistoryItem({required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: item.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              item.title,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w500,
                fontSize: 14,
                color: AppColorStyles.black,
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: Color(0xFF7F7F7F),
              size: 17,
            ),
          ],
        ),
      ),
    );
  }
}

class CompanionHistoryItem {
  final String title;
  final VoidCallback? onTap;

  const CompanionHistoryItem({
    required this.title,
    this.onTap,
  });
}
