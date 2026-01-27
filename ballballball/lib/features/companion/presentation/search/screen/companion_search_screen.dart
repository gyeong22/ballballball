import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../domain/companion_list/companion_list_entity.dart';
import '../../companion_list/widgets/companion_card.dart';
import '../../detail/screen/companion_detail_screen.dart';
import '../provider/companion_search_provider.dart';

/// 동행 검색 화면
class CompanionSearchScreen extends ConsumerStatefulWidget {
  const CompanionSearchScreen({super.key});

  @override
  ConsumerState<CompanionSearchScreen> createState() =>
      _CompanionSearchScreenState();
}

class _CompanionSearchScreenState extends ConsumerState<CompanionSearchScreen> {
  final _searchController = TextEditingController();
  final _focusNode = FocusNode();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    // 화면 열리면 자동으로 키보드 포커스
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(companionSearchNotifierProvider.notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(companionSearchNotifierProvider);

    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 0,
        title: _buildSearchField(),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              '취소',
              style: TextStyle(
                fontSize: 16,
                color: AppColorStyles.gray2,
              ),
            ),
          ),
        ],
      ),
      body: state.when(
        initial: (recentSearches) => _buildRecentSearches(recentSearches),
        searching: () => const Center(child: CircularProgressIndicator()),
        loaded: (query, results, hasMore, currentPage, isLoadingMore,
                recentSearches) =>
            _buildSearchResults(results, hasMore, isLoadingMore),
        empty: (query, recentSearches) => _buildEmptyResult(query),
        error: (message, recentSearches) => _buildError(message),
      ),
    );
  }

  /// 검색 입력 필드
  Widget _buildSearchField() {
    return Container(
      height: 44,
      margin: const EdgeInsets.only(left: 16),
      decoration: BoxDecoration(
        color: AppColorStyles.gray5,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: _searchController,
        focusNode: _focusNode,
        style: const TextStyle(
          fontSize: 16,
          color: AppColorStyles.textPrimary,
        ),
        decoration: InputDecoration(
          hintText: '검색어를 입력하세요',
          hintStyle: TextStyle(
            fontSize: 16,
            color: AppColorStyles.gray3,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: AppColorStyles.gray3,
            size: 22,
          ),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: Icon(
                    Icons.clear,
                    color: AppColorStyles.gray3,
                    size: 20,
                  ),
                  onPressed: () {
                    _searchController.clear();
                    ref.read(companionSearchNotifierProvider.notifier).reset();
                    setState(() {});
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        textInputAction: TextInputAction.search,
        onChanged: (value) => setState(() {}),
        onSubmitted: (value) {
          ref.read(companionSearchNotifierProvider.notifier).search(value);
        },
      ),
    );
  }

  /// 최근 검색어 목록
  Widget _buildRecentSearches(List<String> recentSearches) {
    if (recentSearches.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search,
              size: 64,
              color: AppColorStyles.gray4,
            ),
            const SizedBox(height: 16),
            Text(
              '검색어를 입력해주세요',
              style: TextStyle(
                fontSize: 16,
                color: AppColorStyles.gray2,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '최근 검색',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColorStyles.textPrimary,
                ),
              ),
              GestureDetector(
                onTap: () {
                  ref
                      .read(companionSearchNotifierProvider.notifier)
                      .clearRecentSearches();
                },
                child: Text(
                  '전체 삭제',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColorStyles.gray3,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: recentSearches.length,
            itemBuilder: (context, index) {
              final search = recentSearches[index];
              return _buildRecentSearchItem(search);
            },
          ),
        ),
      ],
    );
  }

  /// 최근 검색어 아이템
  Widget _buildRecentSearchItem(String search) {
    return InkWell(
      onTap: () {
        _searchController.text = search;
        ref.read(companionSearchNotifierProvider.notifier).search(search);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            Icon(
              Icons.history,
              size: 20,
              color: AppColorStyles.gray3,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                search,
                style: const TextStyle(
                  fontSize: 15,
                  color: AppColorStyles.textPrimary,
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                ref
                    .read(companionSearchNotifierProvider.notifier)
                    .removeRecentSearch(search);
              },
              child: Icon(
                Icons.close,
                size: 18,
                color: AppColorStyles.gray3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 검색 결과 목록
  Widget _buildSearchResults(
    List<CompanionEntity> results,
    bool hasMore,
    bool isLoadingMore,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: Text(
            '검색 결과 ${results.length}건',
            style: TextStyle(
              fontSize: 14,
              color: AppColorStyles.gray2,
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.only(bottom: 20),
            itemCount: results.length + (hasMore ? 1 : 0),
            itemBuilder: (context, index) {
              if (index >= results.length) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              final companion = results[index];
              return CompanionCard(
                companion: companion,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => CompanionDetailScreen(
                        companionId: companion.id,
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  /// 검색 결과 없음
  Widget _buildEmptyResult(String query) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: AppColorStyles.gray4,
          ),
          const SizedBox(height: 16),
          Text(
            '"$query"에 대한\n검색 결과가 없습니다',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: AppColorStyles.gray2,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '다른 검색어로 시도해보세요',
            style: TextStyle(
              fontSize: 14,
              color: AppColorStyles.gray3,
            ),
          ),
        ],
      ),
    );
  }

  /// 에러 화면
  Widget _buildError(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 16),
          Text(message),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              final query = _searchController.text;
              if (query.isNotEmpty) {
                ref.read(companionSearchNotifierProvider.notifier).search(query);
              }
            },
            child: const Text('다시 시도'),
          ),
        ],
      ),
    );
  }
}
