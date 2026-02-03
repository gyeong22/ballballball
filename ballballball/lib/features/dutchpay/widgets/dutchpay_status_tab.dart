import 'package:flutter/material.dart';
import '../../../core/theme/app_color_styles.dart';
import '../../../core/theme/app_fonts.dart';

/// 더치페이 상세내역의 미정산/정산완료 탭 바
///
/// 탭 라벨과 각 탭별 건수를 표시하며, 선택된 탭에 밑줄 표시.
class DutchpayStatusTab extends StatelessWidget {
  final int selectedIndex;
  final List<DutchpayTabItem> tabs;
  final ValueChanged<int> onTabChanged;

  const DutchpayStatusTab({
    super.key,
    required this.selectedIndex,
    required this.tabs,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFE5E4E4), width: 1),
        ),
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = index == selectedIndex;
          final tab = tabs[index];
          return GestureDetector(
            onTap: () => onTabChanged(index),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 10),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: isSelected
                        ? AppColorStyles.black
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
              child: Text(
                '${tab.label} ${tab.count}',
                style: KBODiaGothicTextStyle.medium(
                  fontSize: 20,
                  color: isSelected
                      ? const Color(0xFF151414)
                      : const Color(0xFFE5E4E4),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// 탭 항목 데이터
class DutchpayTabItem {
  final String label;
  final int count;

  const DutchpayTabItem({
    required this.label,
    required this.count,
  });
}
