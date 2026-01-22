import 'package:flutter/material.dart';
import '../../../core/theme/app_color_styles.dart';
import '../../../core/theme/app_fonts.dart';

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
        color: widget.backgroundColor ?? AppColorStyles.gray4.withOpacity(0.5),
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
        color: backgroundColor ?? AppColorStyles.gray4.withOpacity(0.5),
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
              color: widget.backgroundColor ?? AppColorStyles.gray4.withOpacity(0.5),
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
          : AppColorStyles.gray4.withOpacity(0.5),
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
