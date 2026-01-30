import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../community_create_state.dart';

class ContentBlocksEditor extends StatelessWidget {
  final List<ContentBlock> blocks;
  final TextEditingController Function(int index, String initialText)
      getController;
  final FocusNode Function(int index) getFocusNode;
  final void Function(int index, String value) onBlockTextChanged;
  final void Function(int index) onBlockTapped;

  const ContentBlocksEditor({
    super.key,
    required this.blocks,
    required this.getController,
    required this.getFocusNode,
    required this.onBlockTextChanged,
    required this.onBlockTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: blocks.asMap().entries.map((entry) {
        final index = entry.key;
        final block = entry.value;

        if (block is TextBlock) {
          return _buildTextBlock(index, block);
        }
        return const SizedBox.shrink();
      }).toList(),
    );
  }

  Widget _buildTextBlock(int index, TextBlock block) {
    final controller = getController(index, block.text);
    final focusNode = getFocusNode(index);

    if (controller.text != block.text) {
      controller.text = block.text;
    }

    return TextField(
      controller: controller,
      focusNode: focusNode,
      onChanged: (value) => onBlockTextChanged(index, value),
      onTap: () => onBlockTapped(index),
      maxLines: null,
      minLines: index == 0 ? 6 : 1,
      textAlignVertical: TextAlignVertical.top,
      style: KBODiaGothicTextStyle.light(
        fontSize: 14,
        color: AppColorStyles.black,
        height: 1.6,
      ),
      decoration: InputDecoration(
        isDense: true,
        contentPadding: EdgeInsets.zero,
        hintText: index == 0 ? '게시글을 작성해주세요' : '',
        hintStyle: KBODiaGothicTextStyle.light(
          fontSize: 14,
          color: AppColorStyles.gray3,
          height: 1.6,
        ),
        border: InputBorder.none,
      ),
    );
  }
}
