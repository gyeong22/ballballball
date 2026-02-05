import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'confirm_delete_dialog.dart';
import '../../domain/entity/community_comment_entity.dart';
import '../../domain/entity/community_post_entity.dart';
import '../community_create/community_create_screen.dart';
import '../community_list/community_list_provider.dart';
import '../community_detail/community_detail_provider.dart';
import 'comment_section.dart';
import 'post_content_card.dart';

class DetailBody extends ConsumerWidget {
  final CommunityPostEntity post;
  final List<CommunityCommentEntity> comments;
  final bool isLoadingCommentsMore;
  final bool commentsHasMore;
  final String currentUserId;
  final String currentUserNickname;

  const DetailBody({
    super.key,
    required this.post,
    required this.comments,
    required this.isLoadingCommentsMore,
    required this.commentsHasMore,
    required this.currentUserId,
    required this.currentUserNickname,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isOwner = post.author.id.toString() == currentUserId;

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(0, 11, 0, 0),
      child: Column(
        children: [
          PostContentCard(
            post: post,
            isOwner: isOwner,
            onEdit: () => _handleEdit(context, ref, post),
            onDelete: () => _handleDelete(context, ref, post),
            onLike: () => ref
                .read(communityDetailNotifierProvider(post.id).notifier)
                .toggleReaction('LIKE'),
            onNotInterested: () => ref
                .read(communityDetailNotifierProvider(post.id).notifier)
                .toggleReaction('NOT_INTERESTED'),
          ),
          const SizedBox(height: 23),
          CommentSection(
            comments: comments,
            isLoadingMore: isLoadingCommentsMore,
            hasMore: commentsHasMore,
            currentUserId: currentUserId,
            currentUserNickname: currentUserNickname,
            onLoadMore: () => ref
                .read(communityDetailNotifierProvider(post.id).notifier)
                .loadMoreComments(),
            onEditSave: (commentId, content) => ref
                .read(communityDetailNotifierProvider(post.id).notifier)
                .updateComment(commentId, content),
            onDelete: (commentId) => _handleDeleteComment(
              context,
              ref,
              post.id,
              commentId,
            ),
            onLike: (commentId) => ref
                .read(communityDetailNotifierProvider(post.id).notifier)
                .toggleCommentLike(commentId),
          ),
        ],
      ),
    );
  }

  Future<void> _handleEdit(
    BuildContext context,
    WidgetRef ref,
    CommunityPostEntity post,
  ) async {
    final updated = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CommunityCreateScreen(initialPost: post),
      ),
    );
    if (updated == true) {
      await ref
          .read(communityDetailNotifierProvider(post.id).notifier)
          .refresh();
    }
  }

  Future<void> _handleDelete(
    BuildContext context,
    WidgetRef ref,
    CommunityPostEntity post,
  ) async {
    final shouldDelete = await ConfirmDeleteDialog.show(context);
    if (!shouldDelete) {
      return;
    }
    try {
      await ref.read(communityUseCaseProvider).deletePost(post.id);
      await ref.read(communityListNotifierProvider.notifier).loadPosts(
            refresh: true,
          );
      if (context.mounted) {
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  Future<void> _handleDeleteComment(
    BuildContext context,
    WidgetRef ref,
    int postId,
    int commentId,
  ) async {
    final shouldDelete = await ConfirmDeleteDialog.show(context);
    if (!shouldDelete) {
      return;
    }
    await ref
        .read(communityDetailNotifierProvider(postId).notifier)
        .deleteComment(commentId);
  }
}
