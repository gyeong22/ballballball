import 'package:flutter/material.dart';
import '../../../core/theme/app_color_styles.dart';
import '../../../core/theme/app_fonts.dart';
import 'package:flutter/widget_previews.dart';

/// 앱 전체에서 사용하는 검색 바
///
/// 사용 예시:
/// ```dart
/// CustomSearchBar(
///   hintText: '동행 모집글 검색',
///   onChanged: (value) => _search(value),
///   onSubmitted: (value) => _submitSearch(value),
/// )
/// ```
class CustomSearchBar extends StatefulWidget {
  final String hintText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onClear;
  final VoidCallback? onTap;
  final bool autofocus;
  final bool readOnly;
  final bool enabled;
  final Color? backgroundColor;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final FocusNode? focusNode;

  const CustomSearchBar({
    super.key,
    this.hintText = '검색어를 입력하세요',
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.onTap,
    this.autofocus = false,
    this.readOnly = false,
    this.enabled = true,
    this.backgroundColor,
    this.borderRadius = 12,
    this.padding,
    this.focusNode,
  });

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  bool _showClear = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _focusNode = widget.focusNode ?? FocusNode();
    _showClear = _controller.text.isNotEmpty;
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  void _onTextChanged() {
    final hasText = _controller.text.isNotEmpty;
    if (_showClear != hasText) {
      setState(() {
        _showClear = hasText;
      });
    }
  }

  void _handleClear() {
    _controller.clear();
    widget.onClear?.call();
    widget.onChanged?.call('');
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: widget.padding,
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? AppColorStyles.gray5.withAlpha(200),
        borderRadius: BorderRadius.circular(widget.borderRadius),
      ),
      child: TextField(
        controller: _controller,
        focusNode: _focusNode,
        onChanged: widget.onChanged,
        onSubmitted: widget.onSubmitted,
        onTap: widget.onTap,
        autofocus: widget.autofocus,
        readOnly: widget.readOnly,
        enabled: widget.enabled,
        textInputAction: TextInputAction.search,
        style: PretendardTextStyle.regular(
          fontSize: 15,
          color: AppColorStyles.textPrimary,
        ),
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: PretendardTextStyle.regular(
            fontSize: 15,
            color: AppColorStyles.textHint,
          ),
          prefixIcon: const Icon(
            Icons.search,
            color: AppColorStyles.gray2,
            size: 22,
          ),
          suffixIcon: _showClear
              ? IconButton(
                  icon: const Icon(
                    Icons.close,
                    color: AppColorStyles.gray2,
                    size: 20,
                  ),
                  onPressed: _handleClear,
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
      ),
    );
  }
}

/// 터치하면 검색 화면으로 이동하는 검색 바 (읽기 전용)
///
/// 사용 예시:
/// ```dart
/// SearchBarButton(
///   hintText: '동행 모집글 검색',
///   onTap: () => Navigator.pushNamed(context, '/search'),
/// )
/// ```
class SearchBarButton extends StatelessWidget {
  final String hintText;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final double borderRadius;
  final EdgeInsetsGeometry? margin;

  const SearchBarButton({
    super.key,
    this.hintText = '검색어를 입력하세요',
    this.onTap,
    this.backgroundColor,
    this.borderRadius = 12,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      child: Material(
        color: backgroundColor ?? AppColorStyles.gray5.withAlpha(200),
        borderRadius: BorderRadius.circular(borderRadius),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                const Icon(
                  Icons.search,
                  color: AppColorStyles.gray2,
                  size: 22,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    hintText,
                    style: PretendardTextStyle.regular(
                      fontSize: 15,
                      color: AppColorStyles.textHint,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 필터 버튼이 포함된 검색 바
///
/// 사용 예시:
/// ```dart
/// SearchBarWithFilter(
///   hintText: '동행 모집글 검색',
///   onChanged: (value) => _search(value),
///   onFilterTap: () => _showFilterSheet(),
///   hasActiveFilter: _hasFilter,
/// )
/// ```
class SearchBarWithFilter extends StatefulWidget {
  final String hintText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onFilterTap;
  final bool hasActiveFilter;
  final Color? backgroundColor;

  const SearchBarWithFilter({
    super.key,
    this.hintText = '검색어를 입력하세요',
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.onFilterTap,
    this.hasActiveFilter = false,
    this.backgroundColor,
  });

  @override
  State<SearchBarWithFilter> createState() => _SearchBarWithFilterState();
}

class _SearchBarWithFilterState extends State<SearchBarWithFilter> {
  late TextEditingController _controller;
  bool _showClear = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _showClear = _controller.text.isNotEmpty;
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _onTextChanged() {
    final hasText = _controller.text.isNotEmpty;
    if (_showClear != hasText) {
      setState(() {
        _showClear = hasText;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: widget.backgroundColor ?? AppColorStyles.gray5.withAlpha(200),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextField(
              controller: _controller,
              onChanged: widget.onChanged,
              onSubmitted: widget.onSubmitted,
              textInputAction: TextInputAction.search,
              style: PretendardTextStyle.regular(
                fontSize: 15,
                color: AppColorStyles.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: PretendardTextStyle.regular(
                  fontSize: 15,
                  color: AppColorStyles.textHint,
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColorStyles.gray2,
                  size: 22,
                ),
                suffixIcon: _showClear
                    ? IconButton(
                        icon: const Icon(
                          Icons.close,
                          color: AppColorStyles.gray2,
                          size: 20,
                        ),
                        onPressed: () {
                          _controller.clear();
                          widget.onChanged?.call('');
                        },
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        _FilterButton(
          onTap: widget.onFilterTap,
          hasActiveFilter: widget.hasActiveFilter,
        ),
      ],
    );
  }
}

class _FilterButton extends StatelessWidget {
  final VoidCallback? onTap;
  final bool hasActiveFilter;

  const _FilterButton({
    this.onTap,
    this.hasActiveFilter = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: hasActiveFilter
          ? AppColorStyles.primary100
          : AppColorStyles.gray5.withAlpha(200),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(
                Icons.tune,
                color: hasActiveFilter ? AppColorStyles.white : AppColorStyles.gray1,
                size: 24,
              ),
              if (hasActiveFilter)
                Positioned(
                  top: -4,
                  right: -4,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppColorStyles.secondaryOrange100,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 검색 히스토리/추천 검색어와 함께 사용하는 검색 바
class SearchBarWithSuggestions extends StatefulWidget {
  final String hintText;
  final List<String> suggestions;
  final List<String> recentSearches;
  final ValueChanged<String>? onSubmitted;
  final ValueChanged<String>? onSuggestionTap;
  final VoidCallback? onClearHistory;

  const SearchBarWithSuggestions({
    super.key,
    this.hintText = '검색어를 입력하세요',
    this.suggestions = const [],
    this.recentSearches = const [],
    this.onSubmitted,
    this.onSuggestionTap,
    this.onClearHistory,
  });

  @override
  State<SearchBarWithSuggestions> createState() => _SearchBarWithSuggestionsState();
}

class _SearchBarWithSuggestionsState extends State<SearchBarWithSuggestions> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  List<String> get _filteredSuggestions {
    if (_query.isEmpty) return [];
    return widget.suggestions
        .where((s) => s.toLowerCase().contains(_query.toLowerCase()))
        .take(5)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomSearchBar(
          controller: _controller,
          focusNode: _focusNode,
          hintText: widget.hintText,
          autofocus: true,
          onChanged: (value) {
            setState(() {
              _query = value;
            });
          },
          onSubmitted: widget.onSubmitted,
        ),
        if (_isFocused) ...[
          const SizedBox(height: 16),
          if (_query.isNotEmpty && _filteredSuggestions.isNotEmpty) ...[
            _buildSuggestionList(_filteredSuggestions, Icons.search),
          ] else if (_query.isEmpty && widget.recentSearches.isNotEmpty) ...[
            _buildSectionHeader('최근 검색', widget.onClearHistory),
            const SizedBox(height: 8),
            _buildSuggestionList(widget.recentSearches, Icons.history),
          ],
        ],
      ],
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback? onClear) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: PretendardTextStyle.semiBold(
            fontSize: 14,
            color: AppColorStyles.textSecondary,
          ),
        ),
        if (onClear != null)
          TextButton(
            onPressed: onClear,
            child: Text(
              '전체 삭제',
              style: PretendardTextStyle.regular(
                fontSize: 13,
                color: AppColorStyles.textHint,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildSuggestionList(List<String> items, IconData icon) {
    return Column(
      children: items.map((item) {
        return InkWell(
          onTap: () {
            _controller.text = item;
            widget.onSuggestionTap?.call(item);
            widget.onSubmitted?.call(item);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                Icon(icon, size: 20, color: AppColorStyles.gray2),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item,
                    style: PretendardTextStyle.regular(
                      fontSize: 15,
                      color: AppColorStyles.textPrimary,
                    ),
                  ),
                ),
                const Icon(
                  Icons.north_west,
                  size: 16,
                  color: AppColorStyles.gray3,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ============= Preview 함수들 =============

/// 기본 CustomSearchBar
@Preview(name: 'Basic Search Bar')
Widget previewBasicSearchBar() {
  return MaterialApp(
    home: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: CustomSearchBar(
          hintText: '동행 모집글 검색',
          controller: TextEditingController(),
        ),
      ),
    ),
  );
}

/// 텍스트가 입력된 SearchBar
@Preview(name: 'Search Bar with Text')
Widget previewSearchBarWithText() {
  return MaterialApp(
    home: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: CustomSearchBar(
          hintText: '동행 모집글 검색',
          controller: TextEditingController(text: '제주도'),
        ),
      ),
    ),
  );
}

/// SearchBarButton (읽기전용)
@Preview(name: 'Search Bar Button')
Widget previewSearchBarButton() {
  return MaterialApp(
    home: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SearchBarButton(
          hintText: '어디로 여행가세요?',
          onTap: () {},
        ),
      ),
    ),
  );
}

/// SearchBarWithFilter
@Preview(name: 'Search Bar with Filter')
Widget previewSearchBarWithFilter() {
  return MaterialApp(
    home: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SearchBarWithFilter(
              hintText: '동행 모집글 검색',
              onFilterTap: () {},
              hasActiveFilter: false,
            ),
            const SizedBox(height: 16),
            SearchBarWithFilter(
              hintText: '동행 모집글 검색',
              onFilterTap: () {},
              hasActiveFilter: true,
            ),
          ],
        ),
      ),
    ),
  );
}

/// 다양한 배경색
@Preview(name: 'Different Background Colors')
Widget previewDifferentBackgrounds() {
  return MaterialApp(
    home: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('기본 배경'),
            const SizedBox(height: 8),
            CustomSearchBar(
              hintText: '검색하세요',
              controller: TextEditingController(),
            ),
            const SizedBox(height: 24),
            const Text('흰색 배경'),
            const SizedBox(height: 8),
            CustomSearchBar(
              hintText: '검색하세요',
              backgroundColor: Colors.white,
              controller: TextEditingController(),
            ),
            const SizedBox(height: 24),
            const Text('회색 배경'),
            const SizedBox(height: 8),
            CustomSearchBar(
              hintText: '검색하세요',
              backgroundColor: Colors.grey.shade200,
              controller: TextEditingController(),
            ),
          ],
        ),
      ),
    ),
  );
}

/// SearchBar 상태 비교
@Preview(name: 'Search Bar States')
Widget previewSearchBarStates() {
  return MaterialApp(
    home: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '빈 상태',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            CustomSearchBar(
              hintText: '검색어를 입력하세요',
              controller: TextEditingController(),
            ),
            const SizedBox(height: 24),
            const Text(
              '입력된 상태 (Clear 버튼)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            CustomSearchBar(
              hintText: '검색어를 입력하세요',
              controller: TextEditingController(text: '제주도 여행'),
            ),
            const SizedBox(height: 24),
            const Text(
              '비활성화',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const CustomSearchBar(
              hintText: '검색 불가',
              enabled: false,
            ),
          ],
        ),
      ),
    ),
  );
}

/// 실제 사용 예시 - 검색 화면
@Preview(name: 'Search Screen Example')
Widget previewSearchScreen() {
  return MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: const Text('검색'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {},
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: CustomSearchBar(
              hintText: '동행 모집글 검색',
              autofocus: true,
              controller: TextEditingController(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 10,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.history),
                  title: Text('최근 검색어 ${index + 1}'),
                  trailing: const Icon(Icons.north_west, size: 16),
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}

/// SearchBarWithSuggestions - 최근 검색어
@Preview(name: 'Search with Recent History')
Widget previewSearchWithHistory() {
  return MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: const Text('검색')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: SearchBarWithSuggestions(
          hintText: '동행 모집글 검색',
          recentSearches: [
            '제주도 여행',
            '부산 맛집',
            '강릉 카페',
            '서울 호텔',
          ],
        ),
      ),
    ),
  );
}

/// SearchBarWithSuggestions - 추천 검색어
@Preview(name: 'Search with Suggestions')
Widget previewSearchWithSuggestions() {
  return MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: const Text('검색')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: SearchBarWithSuggestions(
          hintText: '동행 모집글 검색',
          suggestions: [
            '제주도 여행',
            '제주도 맛집',
            '제주도 카페',
            '제주도 호텔',
            '제주도 렌트카',
          ],
        ),
      ),
    ),
  );
}

/// 홈 화면에서의 SearchBarButton
@Preview(name: 'Home Screen with Search Button')
Widget previewHomeScreenWithSearch() {
  return MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: const Text('동행'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchBarButton(
              hintText: '어디로 여행가세요?',
              onTap: () {},
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 5,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.blue.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.landscape),
                    ),
                    title: Text('동행 모집 ${index + 1}'),
                    subtitle: const Text('제주도 함께 가실 분~'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}

/// 필터 화면 예시
@Preview(name: 'Search with Filter Example')
Widget previewSearchWithFilterExample() {
  return MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: const Text('검색'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchBarWithFilter(
              hintText: '동행 모집글 검색',
              hasActiveFilter: true,
              onFilterTap: () {},
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.blue.shade50,
            child: Row(
              children: [
                Chip(
                  label: const Text('국내'),
                  onDeleted: () {},
                ),
                const SizedBox(width: 8),
                Chip(
                  label: const Text('당일치기'),
                  onDeleted: () {},
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: 10,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text('검색 결과 ${index + 1}'),
                    subtitle: const Text('국내 · 당일치기'),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}

/// 모든 SearchBar 변형 비교
@Preview(name: 'All Search Bar Variants')
Widget previewAllSearchBarVariants() {
  return MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: const Text('SearchBar 변형들'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Custom Search Bar',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            CustomSearchBar(
              hintText: '검색어를 입력하세요',
              controller: TextEditingController(),
            ),
            const SizedBox(height: 24),
            const Text(
              'Search Bar Button',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            SearchBarButton(
              hintText: '검색 화면으로 이동',
              onTap: () {},
            ),
            const SizedBox(height: 24),
            const Text(
              'Search Bar with Filter (Inactive)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            SearchBarWithFilter(
              hintText: '필터와 함께 검색',
              hasActiveFilter: false,
              onFilterTap: () {},
            ),
            const SizedBox(height: 24),
            const Text(
              'Search Bar with Filter (Active)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            SearchBarWithFilter(
              hintText: '필터 적용됨',
              hasActiveFilter: true,
              onFilterTap: () {},
            ),
          ],
        ),
      ),
    ),
  );
}

/// 다양한 힌트 텍스트
@Preview(name: 'Different Hint Texts')
Widget previewDifferentHints() {
  return MaterialApp(
    home: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomSearchBar(
              hintText: '여행지를 검색하세요',
              controller: TextEditingController(),
            ),
            const SizedBox(height: 16),
            CustomSearchBar(
              hintText: '맛집 이름을 입력해주세요',
              controller: TextEditingController(),
            ),
            const SizedBox(height: 16),
            CustomSearchBar(
              hintText: '궁금한 점을 물어보세요',
              controller: TextEditingController(),
            ),
            const SizedBox(height: 16),
            CustomSearchBar(
              hintText: '제목, 내용, 작성자로 검색',
              controller: TextEditingController(),
            ),
          ],
        ),
      ),
    ),
  );
}