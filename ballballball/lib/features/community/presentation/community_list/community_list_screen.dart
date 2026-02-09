import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../domain/entity/community_post_entity.dart';
import '../community_create/community_create_screen.dart';
import '../community_detail/community_detail_screen.dart';
import 'community_list_provider.dart';
import 'community_list_state.dart';
import '../widgets/community_post_card.dart';

class CommunityListScreen extends ConsumerStatefulWidget {
  const CommunityListScreen({super.key});

  @override
  ConsumerState<CommunityListScreen> createState() => _CommunityListScreenState();
}

class _CommunityListScreenState extends ConsumerState<CommunityListScreen> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    // Provider의 build()에서 자동으로 로드하므로 여기서 호출하지 않음
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 200) {
      ref.read(communityListNotifierProvider.notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(communityListNotifierProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        forceMaterialTransparency: true,
        automaticallyImplyLeading: false,
        centerTitle: Navigator.canPop(context),
        leading: Navigator.canPop(context)
            ? IconButton(
                icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                color: AppColorStyles.black,
                onPressed: () => Navigator.of(context).pop(),
              )
            : null,
        title: Text(
          '커뮤니티',
          style: PretendardTextStyle.bold(
            fontSize: 20,
            color: AppColorStyles.black,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: _buildBody(state),
        ),
      ),
      floatingActionButton: _buildCreateButton(context),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }


  Widget _buildBody(CommunityListState state) {
    if (state.isLoading && state.posts.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.errorMessage != null) {
      return _buildError(state.errorMessage!);
    }
    if (state.posts.isEmpty) {
      return state.isInitialized ? _buildEmpty() : const SizedBox.shrink();
    }
    return _buildList(
      posts: state.posts,
      hasMore: state.hasMore,
      isLoadingMore: state.isLoadingMore,
    );
  }

  Widget _buildList({
    required List<CommunityPostEntity> posts,
    required bool hasMore,
    required bool isLoadingMore,
  }) {
    return RefreshIndicator(
      onRefresh: () =>
          ref.read(communityListNotifierProvider.notifier).loadPosts(refresh: true),
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.only(top: 8, bottom: 24),
        itemCount: posts.length + (hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= posts.length) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          final post = posts[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: CommunityPostCard(
              post: post,
              onMore: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => CommunityDetailScreen(
                      postId: post.id,
                      initialPost: post,
                    ),
                  ),
                );
              },
              onLike: () => ref
                  .read(communityListNotifierProvider.notifier)
                  .toggleReaction(postId: post.id, type: 'LIKE'),
              onNotInterested: () => ref
                  .read(communityListNotifierProvider.notifier)
                  .toggleReaction(postId: post.id, type: 'NOT_INTERESTED'),
            ),
          );
        },
      ),
    );
  }

  Widget _buildError(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 48,
            color: AppColorStyles.gray2,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: KBODiaGothicTextStyle.medium(
              fontSize: 14,
              color: AppColorStyles.gray1,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              ref.read(communityListNotifierProvider.notifier).loadPosts(refresh: true);
            },
            child: const Text('다시 시도'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.inbox_outlined,
            size: 48,
            color: AppColorStyles.gray2,
          ),
          const SizedBox(height: 16),
          Text(
            '등록된 게시글이 없습니다.',
            style: KBODiaGothicTextStyle.medium(
              fontSize: 14,
              color: AppColorStyles.gray1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCreateButton(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFFBFE6FF), Color(0xFFE9D9FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFBFE6FF).withAlpha(100),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: FloatingActionButton(
        heroTag: 'community_fab',
        backgroundColor: Colors.transparent,
        elevation: 0,
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const CommunityCreateScreen(),
            ),
          );
        },
        child: const Icon(Icons.edit_outlined, color: Colors.white, size: 20),
      ),
    );
  }
}
