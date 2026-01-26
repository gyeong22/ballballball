import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../data/data_source/mock_community_data_source.dart';
import '../../domain/entity/community_post_entity.dart';
import 'community_create_provider.dart';
import 'community_create_state.dart';

class CommunityCreateScreen extends ConsumerStatefulWidget {
  const CommunityCreateScreen({
    super.key,
    this.initialPost,
  });

  final CommunityPostEntity? initialPost;

  @override
  ConsumerState<CommunityCreateScreen> createState() =>
      _CommunityCreateScreenState();
}

class _CommunityCreateScreenState extends ConsumerState<CommunityCreateScreen> {
  final TextEditingController _titleController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();
  final Map<int, TextEditingController> _blockControllers = {};
  final Map<int, FocusNode> _blockFocusNodes = {};
  int _activeBlockIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final notifier = ref.read(communityCreateNotifierProvider.notifier);
      if (widget.initialPost != null) {
        notifier.initializeFromPost(widget.initialPost!);
        _titleController.text = widget.initialPost!.title;
      } else {
        notifier.reset();
        _titleController.clear();
      }
      _blockControllers.clear();
      _blockFocusNodes.clear();
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    for (final controller in _blockControllers.values) {
      controller.dispose();
    }
    for (final focusNode in _blockFocusNodes.values) {
      focusNode.dispose();
    }
    super.dispose();
  }

  TextEditingController _getController(int index, String initialText) {
    if (!_blockControllers.containsKey(index)) {
      _blockControllers[index] = TextEditingController(text: initialText);
    }
    return _blockControllers[index]!;
  }

  FocusNode _getFocusNode(int index) {
    if (!_blockFocusNodes.containsKey(index)) {
      _blockFocusNodes[index] = FocusNode();
      _blockFocusNodes[index]!.addListener(() {
        if (_blockFocusNodes[index]!.hasFocus) {
          _activeBlockIndex = index;
          ref.read(communityCreateNotifierProvider.notifier).setActiveBlock(index);
        }
      });
    }
    return _blockFocusNodes[index]!;
  }

  Future<void> _pickImage() async {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      _insertImage(image.path);
    }
  }

  void _addMockImage() {
    final mockUrl = MockCommunityDataSource.getRandomMockImageUrl();
    _insertImage(mockUrl);
  }

  void _insertImage(String imagePath) {
    final controller = _blockControllers[_activeBlockIndex];
    int cursorPos = -1;
    final focusIndex = _activeBlockIndex;

    if (controller != null && controller.selection.isValid) {
      cursorPos = controller.selection.baseOffset;
      if (cursorPos < 0) {
        cursorPos = controller.text.length;
      }
    }

    ref.read(communityCreateNotifierProvider.notifier).insertImageAfterBlock(
      _activeBlockIndex,
      imagePath,
      cursorPosition: cursorPos,
    );

    final blocksLength =
        ref.read(communityCreateNotifierProvider).blocks.length;
    final targetIndex = focusIndex.clamp(0, blocksLength - 1);

    _blockControllers.clear();
    _blockFocusNodes.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final focusNode = _getFocusNode(targetIndex);
        focusNode.requestFocus();
      }
    });
  }

  Future<void> _handleSubmit() async {
    final success = await ref
        .read(communityCreateNotifierProvider.notifier)
        .submit();

    if (!mounted) return;

    if (success) {
      Navigator.of(context).pop(true);
      return;
    }

    final message = ref.read(communityCreateNotifierProvider).errorMessage;
    if (message != null && message.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(communityCreateNotifierProvider);

    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: _buildAppBar(state),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              _buildTitleField(),
              const Divider(color: AppColorStyles.gray4, height: 1),
              const SizedBox(height: 10),
              _buildContentBlocks(state),
              const SizedBox(height: 36),
              const Divider(color: AppColorStyles.gray4, height: 1),
              const SizedBox(height: 8),
              _buildPhotoSection(state),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(CommunityCreateState state) {
    return AppBar(
      backgroundColor: AppColorStyles.white,
      elevation: 0,
      leading: IconButton(
        onPressed: () => Navigator.of(context).pop(),
        icon: const Icon(Icons.arrow_back_ios_new),
        color: AppColorStyles.black,
        iconSize: 20,
      ),
      centerTitle: true,
      title: null,
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Divider(height: 1, thickness: 1, color: AppColorStyles.gray4),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: GestureDetector(
            onTap: state.canSubmit ? _handleSubmit : null,
            child: Center(
              child: state.isSubmitting
                  ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
                  : Text(
                '등록',
                style: KBODiaGothicTextStyle.light(
                  fontSize: 18,
                  color: state.canSubmit
                      ? AppColorStyles.primary100
                      : AppColorStyles.gray3,
                  height: 1.2,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTitleField() {
    return TextField(
      controller: _titleController,
      onChanged: (value) => ref
          .read(communityCreateNotifierProvider.notifier)
          .updateTitle(value),
      style: KBODiaGothicTextStyle.light(
        fontSize: 20,
        color: AppColorStyles.black,
        height: 1.05,
      ),
      decoration: InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        hintText: '제목',
        hintStyle: KBODiaGothicTextStyle.light(
          fontSize: 20,
          color: AppColorStyles.gray3,
          height: 1.05,
        ),
        border: InputBorder.none,
      ),
    );
  }
  Widget _buildContentBlocks(CommunityCreateState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: state.blocks.asMap().entries.map((entry) {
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
    final controller = _getController(index, block.text);
    final focusNode = _getFocusNode(index);

    if (controller.text != block.text) {
      controller.text = block.text;
    }

    return TextField(
      controller: controller,
      focusNode: focusNode,
      onChanged: (value) {
        ref.read(communityCreateNotifierProvider.notifier).updateBlockText(index, value);
      },
      onTap: () {
        _activeBlockIndex = index;
      },
      maxLines: null,
      minLines: index == 0 ? 6 : 1,
      textAlignVertical: TextAlignVertical.top,
      style: KBODiaGothicTextStyle.light(
        fontSize: 15,
        color: AppColorStyles.black,
        height: 1.4,
      ),
      decoration: InputDecoration(
        isDense: true,
        contentPadding: EdgeInsets.zero,
        hintText: index == 0 ? '게시글을 작성해주세요' : '',
        hintStyle: KBODiaGothicTextStyle.light(
          fontSize: 15,
          color: AppColorStyles.gray3,
          height: 1.4,
        ),
        border: InputBorder.none,
      ),
    );
  }

  Widget _buildImageWidget(String imagePath, {double? width}) {
    if (imagePath.startsWith('http')) {
      return Image.network(
        imagePath,
        width: width,
        fit: width != null ? BoxFit.cover : BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: width ?? 200,
            height: 150,
            color: AppColorStyles.gray4,
            child: const Icon(Icons.broken_image, color: AppColorStyles.gray2),
          );
        },
      );
    }
    return Image.file(
      File(imagePath),
      width: width,
      fit: width != null ? BoxFit.cover : BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width ?? 200,
          height: 150,
          color: AppColorStyles.gray4,
          child: const Icon(Icons.broken_image, color: AppColorStyles.gray2),
        );
      },
    );
  }

  Widget _buildPhotoSection(CommunityCreateState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '사진 등록(선택)',
              style: KBODiaGothicTextStyle.light(
                fontSize: 15,
                color: AppColorStyles.gray3,
                height: 1.4,
              ),
            ),
            const Spacer(),
            Text(
              '*최대 5장까지 가능',
              style: KBODiaGothicTextStyle.light(
                fontSize: 11,
                color: AppColorStyles.gray3,
                height: 1.4,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _buildAddPhotoButton(),
            ..._buildPhotoThumbnails(state),
          ],
        ),
      ],
    );
  }

  Widget _buildAddPhotoButton() {
    return GestureDetector(
      onTap: _pickImage,
      onLongPress: _addMockImage,
      child: Container(
        width: 78,
        height: 78,
        decoration: BoxDecoration(
          color: AppColorStyles.gray4,
          borderRadius: BorderRadius.circular(6),
        ),
        child: const Icon(
          Icons.add,
          size: 36,
          color: AppColorStyles.gray2,
        ),
      ),
    );
  }

  List<Widget> _buildPhotoThumbnails(CommunityCreateState state) {
    return state.blocks.asMap().entries.where((entry) {
      return entry.value is ImageBlock;
    }).map((entry) {
      final index = entry.key;
      final block = entry.value as ImageBlock;
      return Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: _buildImageWidget(
              block.path,
              width: 78,
            ),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: GestureDetector(
              onTap: () {
                ref.read(communityCreateNotifierProvider.notifier).removeBlock(index);
                _blockControllers.clear();
                _blockFocusNodes.clear();
              },
              child: Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: AppColorStyles.black.withOpacity(0.54),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.close,
                  size: 12,
                  color: AppColorStyles.white,
                ),
              ),
            ),
          ),
        ],
      );
    }).toList();
  }
}
