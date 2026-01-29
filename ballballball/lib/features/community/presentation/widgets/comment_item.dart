import 'package:flutter/material.dart';

import '../../domain/entity/community_comment_entity.dart';
import '../utils/time_formatter.dart';
import 'comment_item_body.dart';

class CommentItem extends StatefulWidget {
  final CommunityCommentEntity comment;
  final String currentUserNickname;
  final VoidCallback onLike;
  final ValueChanged<String> onEditSave;
  final VoidCallback onDelete;

  const CommentItem({
    super.key,
    required this.comment,
    required this.currentUserNickname,
    required this.onLike,
    required this.onEditSave,
    required this.onDelete,
  });

  @override
  State<CommentItem> createState() => _CommentItemState();
}

class _CommentItemState extends State<CommentItem> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.comment.content);
    _focusNode = FocusNode();
  }

  @override
  void didUpdateWidget(covariant CommentItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.comment.content != widget.comment.content && !_isEditing) {
      _controller.text = widget.comment.content;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _startEdit() {
    setState(() {
      _isEditing = true;
      _controller.text = widget.comment.content;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusNode.requestFocus();
      }
    });
  }

  void _cancelEdit() {
    setState(() {
      _isEditing = false;
      _controller.text = widget.comment.content;
    });
  }

  void _saveEdit() {
    final trimmed = _controller.text.trim();
    if (trimmed.isEmpty) {
      return;
    }
    widget.onEditSave(trimmed);
    setState(() {
      _isEditing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isOwner = widget.comment.author.nickname == widget.currentUserNickname;
    final isEdited = widget.comment.updatedAt.isAfter(
      widget.comment.createdAt.add(const Duration(seconds: 1)),
    );
    final timeAgo = formatTimeAgo(widget.comment.createdAt);

    return CommentItemBody(
      comment: widget.comment,
      isEditing: _isEditing,
      isOwner: isOwner,
      isEdited: isEdited,
      timeAgo: timeAgo,
      controller: _controller,
      focusNode: _focusNode,
      onLike: widget.onLike,
      onStartEdit: _startEdit,
      onCancelEdit: _cancelEdit,
      onSaveEdit: _saveEdit,
      onDelete: widget.onDelete,
    );
  }
}
