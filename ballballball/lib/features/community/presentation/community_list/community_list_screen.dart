import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../shared/widgets/app_bar/custom_app_bar.dart';
import '../../../../shared/widgets/navigation/main_navigation_bar.dart';
import 'community_list_provider.dart';
import 'widgets/community_post_card.dart';

class CommunityListScreen extends ConsumerStatefulWidget {
  const CommunityListScreen({super.key});

  @override
  ConsumerState<CommunityListScreen> createState() => _CommunityListScreenState();
}

class _CommunityListScreenState extends ConsumerState<CommunityListScreen> {
  late final ScrollController _scrollController;
  static const int _bottomIndex = 2;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    Future.microtask(() {
      ref.read(communityListNotifierProvider.notifier).loadPosts();
    });
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) {
      return;
    }
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 200) {
      ref.read(communityListNotifierProvider.notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(communityListNotifierProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: CustomAppBar(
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
            padding: EdgeInsets.only(right: 12),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.notifications_none),
                  color: AppColorStyles.black,
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.chat_bubble_outline),
                  color: AppColorStyles.black,
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: MainNavigationBar(
        currentIndex: _bottomIndex,
        onTap: (_) {},
        backgroundColor: AppColorStyles.white,
        selectedItemColor: AppColorStyles.gray1,
        unselectedItemColor: const Color(0xFFCECECE),
        items: const [
          NavigationItem(icon: Icons.home, activeIcon: Icons.home),
          NavigationItem(icon: Icons.groups_outlined, activeIcon: Icons.groups),
          NavigationItem(icon: Icons.article_outlined, activeIcon: Icons.article),
          NavigationItem(
            icon: Icons.confirmation_num_outlined,
            activeIcon: Icons.confirmation_num,
          ),
          NavigationItem(icon: Icons.menu, activeIcon: Icons.menu),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: state.isLoading && state.posts.isEmpty
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                  onRefresh: () => ref
                      .read(communityListNotifierProvider.notifier)
                      .loadPosts(refresh: true),
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.only(top: 8, bottom: 24),
                    itemCount: state.posts.length + (state.hasMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index >= state.posts.length) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }

                      final post = state.posts[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: CommunityPostCard(
                          post: post,
                          onMore: () {},
                          onLike: () => ref
                              .read(communityListNotifierProvider.notifier)
                              .toggleReaction(postId: post.id, type: 'LIKE'),
                          onDislike: () => ref
                              .read(communityListNotifierProvider.notifier)
                              .toggleReaction(postId: post.id, type: 'DISLIKE'),
                        ),
                      );
                    },
                  ),
                ),
        ),
      ),
      floatingActionButton: _buildCreateButton(context),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildCreateButton(BuildContext context) {
    return Padding(
      // position to float above the bottom bar
      padding: const EdgeInsets.only(bottom: 6, right: 6),
      child: SizedBox(
        width: 72,
        height: 72,
        child: FloatingActionButton(
          backgroundColor: const Color(0xFFEBF8FF),
          elevation: 4,
          shape: const CircleBorder(),
          onPressed: () {
            Navigator.of(context).pushNamed('/community/create');
          },
          child: const Icon(
            Icons.add,
            color: Color(0xFF0096E9),
            size: 40,
          ),
        ),
      ),
    );
  }
}
