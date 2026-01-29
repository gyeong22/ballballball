import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';

class CommentInputBar extends StatefulWidget {
  final Future<void> Function(String text) onSubmit;

  const CommentInputBar({
    super.key,
    required this.onSubmit,
  });

  @override
  State<CommentInputBar> createState() => _CommentInputBarState();
}

class _CommentInputBarState extends State<CommentInputBar> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      return;
    }
    await widget.onSubmit(text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        border: Border(
          top: BorderSide(color: AppColorStyles.gray4),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: AppColorStyles.gray5,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.centerLeft,
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: '댓글을 남겨주세요.',
                  hintStyle: KBODiaGothicTextStyle.medium(
                    fontSize: 14,
                    color: AppColorStyles.gray2,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                style: KBODiaGothicTextStyle.medium(
                  fontSize: 14,
                  color: AppColorStyles.gray1,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: _handleSubmit,
            child: Text(
              '등록',
              style: KBODiaGothicTextStyle.medium(
                fontSize: 14,
                color: AppColorStyles.gray2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
