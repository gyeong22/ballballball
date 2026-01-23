import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widget_previews.dart';
import '../../../core/theme/app_color_styles.dart';
import '../../../core/theme/app_fonts.dart';

/// 카테고리 칩과 검색이 포함된 AppBar
class CategorySearchAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<String> categories;
  final String? selectedCategory;
  final ValueChanged<String>? onCategorySelected;
  final VoidCallback? onSearchTap;
  final String searchHint;
  final Widget? trailing;
  final Color? backgroundColor;
  final double categoryHeight;

  const CategorySearchAppBar({
    super.key,
    required this.title,
    required this.categories,
    this.selectedCategory,
    this.onCategorySelected,
    this.onSearchTap,
    this.searchHint = '키워드를 입력해주세요',
    this.trailing,
    this.backgroundColor,
    this.categoryHeight = 50,
  });

  @override
  Size get preferredSize => Size.fromHeight(
    kToolbarHeight + categoryHeight + 72, // 👈 70 → 72로 증가
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor ?? AppColorStyles.white,
      child: SafeArea(
        bottom: false, // 👈 추가
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 상단 타이틀 바
            SizedBox(
              height: kToolbarHeight,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Text(
                      title,
                      style: PretendardTextStyle.bold(
                        fontSize: 22,
                        color: AppColorStyles.black,
                      ),
                    ),
                    const Spacer(),
                    if (trailing != null) trailing!,
                  ],
                ),
              ),
            ),

            // 카테고리 칩들
            SizedBox(
              height: categoryHeight,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final isSelected = category == selectedCategory;

                  return _CategoryChip(
                    label: category,
                    isSelected: isSelected,
                    onTap: () => onCategorySelected?.call(category),
                  );
                },
              ),
            ),

            // 검색바
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              child: _SearchBar(
                hint: searchHint,
                onTap: onSearchTap,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 카테고리 칩
class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  const _CategoryChip({
    required this.label,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColorStyles.primary100 : AppColorStyles.primary20,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Text(
            label,
            style: PretendardTextStyle.semiBold(
              fontSize: 15,
              color: isSelected ? AppColorStyles.white : AppColorStyles.primary100,
            ),
          ),
        ),
      ),
    );
  }
}

/// 검색바
class _SearchBar extends StatelessWidget {
  final String hint;
  final VoidCallback? onTap;

  const _SearchBar({
    required this.hint,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 46, // 👈 48 → 46으로 감소
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11), // 👈 12 → 11로 감소
        decoration: BoxDecoration(
          color: AppColorStyles.gray5.withAlpha(200),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              Icons.search,
              color: AppColorStyles.gray2,
              size: 22,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                hint,
                style: PretendardTextStyle.regular(
                  fontSize: 15,
                  color: AppColorStyles.gray2,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============= Preview 함수들 (변경 없음) =============

/// 기본 CategorySearchAppBar
@Preview(name: 'Category Search AppBar')
Widget previewCategorySearchAppBar() {
  return MaterialApp(
    home: Scaffold(
      appBar: CategorySearchAppBar(
        title: '동행',
        categories: ['같이가요', '같이사요', '같이봐요'],
        selectedCategory: '같이가요',
        onCategorySelected: (category) {},
        onSearchTap: () {},
        trailing: IconButton(
          icon: const Icon(Icons.chat_bubble_outline),
          onPressed: () {},
        ),
      ),
      body: const Center(
        child: Text('메인 컨텐츠'),
      ),
    ),
  );
}


/// 선택된 카테고리 변경
@Preview(name: 'Different Selected Category')
Widget previewDifferentCategory() {
  return MaterialApp(
    home: Scaffold(
      appBar: CategorySearchAppBar(
        title: '동행',
        categories: ['같이가요', '같이사요', '같이봐요'],
        selectedCategory: '같이사요',
        onCategorySelected: (category) {},
        onSearchTap: () {},
      ),
      body: const Center(
        child: Text('메인 컨텐츠'),
      ),
    ),
  );
}

/// 많은 카테고리
@Preview(name: 'Many Categories')
Widget previewManyCategories() {
  return MaterialApp(
    home: Scaffold(
      appBar: CategorySearchAppBar(
        title: '여행',
        categories: [
          '전체',
          '국내여행',
          '해외여행',
          '맛집',
          '카페',
          '쇼핑',
          '숙소',
          '교통',
        ],
        selectedCategory: '국내여행',
        onCategorySelected: (category) {},
        onSearchTap: () {},
      ),
      body: const Center(
        child: Text('메인 컨텐츠'),
      ),
    ),
  );
}

/// 선택 없음
@Preview(name: 'No Selection')
Widget previewNoSelection() {
  return MaterialApp(
    home: Scaffold(
      appBar: CategorySearchAppBar(
        title: '동행',
        categories: ['같이가요', '같이사요', '같이봐요'],
        onCategorySelected: (category) {},
        onSearchTap: () {},
      ),
      body: const Center(
        child: Text('메인 컨텐츠'),
      ),
    ),
  );
}

/// 커스텀 검색 힌트
@Preview(name: 'Custom Search Hint')
Widget previewCustomSearchHint() {
  return MaterialApp(
    home: Scaffold(
      appBar: CategorySearchAppBar(
        title: '맛집',
        categories: ['한식', '중식', '일식', '양식'],
        selectedCategory: '한식',
        searchHint: '맛집 이름이나 지역을 검색하세요',
        onCategorySelected: (category) {},
        onSearchTap: () {},
      ),
      body: const Center(
        child: Text('메인 컨텐츠'),
      ),
    ),
  );
}

/// 다른 trailing 아이콘
@Preview(name: 'Different Trailing Icon')
Widget previewDifferentTrailing() {
  return MaterialApp(
    home: Scaffold(
      appBar: CategorySearchAppBar(
        title: '동행',
        categories: ['같이가요', '같이사요', '같이봐요'],
        selectedCategory: '같이가요',
        onCategorySelected: (category) {},
        onSearchTap: () {},
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.settings_outlined),
              onPressed: () {},
            ),
          ],
        ),
      ),
      body: const Center(
        child: Text('메인 컨텐츠'),
      ),
    ),
  );
}

/// 스크롤 가능한 컨텐츠와 함께
@Preview(name: 'With Scrollable Content')
Widget previewWithScrollableContent() {
  return MaterialApp(
    home: Scaffold(
      appBar: CategorySearchAppBar(
        title: '동행',
        categories: ['같이가요', '같이사요', '같이봐요'],
        selectedCategory: '같이가요',
        onCategorySelected: (category) {},
        onSearchTap: () {},
        trailing: IconButton(
          icon: const Icon(Icons.chat_bubble_outline),
          onPressed: () {},
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 20,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.person),
              ),
              title: Text('동행 모집 ${index + 1}'),
              subtitle: const Text('제주도 함께 가실 분 구해요'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          );
        },
      ),
    ),
  );
}