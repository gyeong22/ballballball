import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../domain/entity/community_comment_entity.dart';
import 'community_user_avatar.dart';
import 'comment_item_actions.dart';

class CommentItemBody extends StatelessWidget {
  final CommunityCommentEntity comment;
  final bool isEditing;
  final bool isOwner;
  final bool isEdited;
  final DateTime createdAt;
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onStartEdit;
  final VoidCallback onCancelEdit;
  final VoidCallback onSaveEdit;
  final VoidCallback onDelete;
  final VoidCallback onLike;

  const CommentItemBody({
    super.key,
    required this.comment,
    required this.isEditing,
    required this.isOwner,
    required this.isEdited,
    required this.createdAt,
    required this.controller,
    required this.focusNode,
    required this.onStartEdit,
    required this.onCancelEdit,
    required this.onSaveEdit,
    required this.onDelete,
    required this.onLike,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommunityUserAvatar(
            imageUrl: comment.author.profileImageKey,
            radius: 14,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  comment.author.nickname,
                  style: KBODiaGothicTextStyle.medium(
                    fontSize: 14,
                    color: AppColorStyles.black,
                  ),
                ),
                const SizedBox(height: 4),
                isEditing
                    ? _EditField(
                        controller: controller,
                        focusNode: focusNode,
                      )
                    : Text(
                        comment.content,
                        style: KBODiaGothicTextStyle.medium(
                          fontSize: 14,
                          height: 1.6,
                          color: AppColorStyles.black,
                        ),
                      ),
                const SizedBox(height: 10),
                CommentItemActions(
                  createdAt: createdAt,
                  isEdited: isEdited,
                  isOwner: isOwner,
                  isEditing: isEditing,
                  likeCount: comment.likeCount,
                  isLiked: comment.isLiked,
                  onStartEdit: onStartEdit,
                  onCancelEdit: onCancelEdit,
                  onSaveEdit: onSaveEdit,
                  onDelete: onDelete,
                  onLike: onLike,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EditField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;

  const _EditField({
    required this.controller,
    required this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      autofocus: true,
      cursorColor: AppColorStyles.black,
      maxLines: null,
      decoration: const InputDecoration(
        isDense: true,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: AppColorStyles.primary100),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColorStyles.primary100),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColorStyles.primary100),
        ),
      ),
      style: KBODiaGothicTextStyle.medium(
        fontSize: 14,
        height: 1.6,
        color: AppColorStyles.black,
      ),
    );
  }
}
