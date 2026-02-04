import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../temporary_user/current_user_provider.dart';
import '../../domain/entity/community_post_entity.dart';
import 'community_detail_provider.dart';
import 'community_detail_state.dart';
import '../widgets/comment_input_bar.dart';
import '../widgets/detail_app_bar.dart';
import '../widgets/detail_body.dart';
import '../widgets/detail_error.dart';

class CommunityDetailScreen extends ConsumerStatefulWidget {
  final int postId;
  final CommunityPostEntity? initialPost;

  const CommunityDetailScreen({
    super.key,
    required this.postId,
    this.initialPost,
  });

  @override
  ConsumerState<CommunityDetailScreen> createState() => _CommunityDetailScreenState();
}

class _CommunityDetailScreenState extends ConsumerState<CommunityDetailScreen> {
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    // 3초마다 자동 갱신 (다른 기기에서 변경된 내용 반영)
    _refreshTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      ref.read(communityDetailNotifierProvider(widget.postId).notifier).silentRefresh();
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(communityDetailNotifierProvider(widget.postId));
    final currentUser = ref.watch(currentUserProvider);
    final currentUserId = currentUser?.id ?? '';
    final currentUserNickname = currentUser?.nickname ?? '';
    final post = state.post ?? widget.initialPost;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      appBar: const DetailAppBar(),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const Divider(height: 1, color: AppColorStyles.gray4),
            Expanded(
              child: _buildBody(
                state: state,
                post: post,
                currentUserId: currentUserId,
                currentUserNickname: currentUserNickname,
              ),
            ),
            CommentInputBar(
              onSubmit: (text) => ref
                  .read(communityDetailNotifierProvider(widget.postId).notifier)
                  .createComment(text),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody({
    required CommunityDetailState state,
    required CommunityPostEntity? post,
    required String currentUserId,
    required String currentUserNickname,
  }) {
    if (state.isLoading && post == null) {
      return const Center(child: CircularProgressIndicator());
    }

    if (post == null) {
      return DetailError(message: state.errorMessage);
    }

    return DetailBody(
      post: post,
      comments: state.comments,
      isLoadingCommentsMore: state.isLoadingCommentsMore,
      commentsHasMore: state.commentsHasMore,
      currentUserId: currentUserId,
      currentUserNickname: currentUserNickname,
    );
  }
}
