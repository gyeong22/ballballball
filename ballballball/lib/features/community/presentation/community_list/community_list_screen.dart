import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../shared/widgets/app_bar/custom_app_bar.dart';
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
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    Future.microtask(() {
      ref.read(communityListNotifierProvider.notifier).loadPosts();
    });
    // 3초마다 자동 갱신 (깜빡임 없이)
    _refreshTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      ref.read(communityListNotifierProvider.notifier).silentRefresh();
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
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
      backgroundColor: const Color(0xFFF3F3F3),
      appBar: CustomAppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: false,
        titleWidget: const Padding(
          padding: EdgeInsets.only(left: 9),
          child: Text(
            '뽈뽈뽈',
            style: TextStyle(
              fontFamily: AppFonts.kboDiaGothic,
              fontSize: 30,
              fontWeight: FontWeight.w700,
              height: 1.5,
              color: AppColorStyles.black,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {},
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 28,
                    minHeight: 28,
                  ),
                  icon: const Icon(
                    Icons.notifications_none,
                    size: 28,
                  ),
                  color: AppColorStyles.black,
                ),
                const SizedBox(width: 7),
                IconButton(
                  onPressed: () {},
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 28,
                    minHeight: 28,
                  ),
                  icon: const Icon(
                    Icons.chat_bubble_outline,
                    size: 28,
                  ),
                  color: AppColorStyles.black,
                ),
              ],
            ),
          ),
        ],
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
    return Padding(
      padding: const EdgeInsets.only(bottom: 6, right: 6),
      child: SizedBox(
        width: 72,
        height: 72,
        child: FloatingActionButton(
          heroTag: 'community_fab',
          backgroundColor: AppColorStyles.primary20,
          elevation: 4,
          shape: const CircleBorder(),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const CommunityCreateScreen(),
              ),
            );
          },
          child: const Icon(
            Icons.add,
            color: AppColorStyles.primary100,
            size: 40,
          ),
        ),
      ),
    );
  }
}
