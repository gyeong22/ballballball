import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../community_create_provider.dart';
import 'content_blocks_editor.dart';
import 'photo_section.dart';
import 'title_field.dart';

class CreateBody extends ConsumerWidget {
  final TextEditingController titleController;
  final void Function(String) onTitleChanged;
  final VoidCallback onAddPhoto;
  final VoidCallback onAddMockPhoto;
  final void Function(int) onRemovePhoto;
  final TextEditingController Function(int, String) getController;
  final FocusNode Function(int) getFocusNode;
  final void Function(int) onBlockTapped;

  const CreateBody({
    super.key,
    required this.titleController,
    required this.onTitleChanged,
    required this.onAddPhoto,
    required this.onAddMockPhoto,
    required this.onRemovePhoto,
    required this.getController,
    required this.getFocusNode,
    required this.onBlockTapped,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(communityCreateNotifierProvider);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 21),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            TitleField(
              controller: titleController,
              onChanged: onTitleChanged,
            ),
            const Divider(color: AppColorStyles.gray4, height: 1),
            const SizedBox(height: 10),
            ContentBlocksEditor(
              blocks: state.blocks,
              getController: getController,
              getFocusNode: getFocusNode,
              onBlockTextChanged: ref
                  .read(communityCreateNotifierProvider.notifier)
                  .updateBlockText,
              onBlockTapped: onBlockTapped,
            ),
            const SizedBox(height: 36),
            const Divider(color: AppColorStyles.gray4, height: 1),
            const SizedBox(height: 8),
            PhotoSection(
              state: state,
              onAddPhoto: onAddPhoto,
              onAddMockPhoto: onAddMockPhoto,
              onRemovePhoto: onRemovePhoto,
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
