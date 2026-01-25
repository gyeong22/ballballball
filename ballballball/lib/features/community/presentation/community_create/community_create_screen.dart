import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../data/data_source/mock_community_data_source.dart';
import 'community_create_provider.dart';
import 'community_create_state.dart';

class CommunityCreateScreen extends ConsumerStatefulWidget {
  const CommunityCreateScreen({super.key});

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
      ref.read(communityCreateNotifierProvider.notifier).reset();
      _titleController.clear();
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
        child: Column(
          children: [
            Expanded(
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
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            _buildToolbar(),
          ],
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
      title: Text(
        '게시글',
        style: KBODiaGothicTextStyle.medium(
          fontSize: 18,
          color: AppColorStyles.black,
          height: 1.2,
        ),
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
        } else if (block is ImageBlock) {
          return _buildImageBlock(index, block);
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
      minLines: index == 0 ? 3 : 1,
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

  Widget _buildImageBlock(int index, ImageBlock block) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: _buildImageWidget(block.path),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: GestureDetector(
              onTap: () {
                ref.read(communityCreateNotifierProvider.notifier).removeBlock(index);
                _blockControllers.clear();
                _blockFocusNodes.clear();
              },
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: AppColorStyles.black.withOpacity(0.54),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.close,
                  size: 16,
                  color: AppColorStyles.white,
                ),
              ),
            ),
          ),
        ],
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

  Widget _buildToolbar() {
    return Container(
      height: 67,
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        border: Border(
          top: BorderSide(color: AppColorStyles.gray4),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 17),
        child: Row(
          children: [
            _ImageToolIcon(
              onTap: _pickImage,
              onLongPress: _addMockImage,
            ),
            const SizedBox(width: 30),
            const _TextToolIcon(),
            const SizedBox(width: 30),
            const _ListToolIcon(),
          ],
        ),
      ),
    );
  }
}

class _ImageToolIcon extends StatelessWidget {
  const _ImageToolIcon({this.onTap, this.onLongPress});

  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: const SizedBox(
        width: 36,
        height: 36,
        child: CustomPaint(
          painter: _ImageOutlineIconPainter(),
        ),
      ),
    );
  }
}

class _TextToolIcon extends StatelessWidget {
  const _TextToolIcon();

  @override
  Widget build(BuildContext context) {
    return Text(
      'T',
      style: KBODiaGothicTextStyle.light(
        fontSize: 32,
        color: AppColorStyles.gray2,
        height: 0.7,
      ),
    );
  }
}

class _ListToolIcon extends StatelessWidget {
  const _ListToolIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20,
      height: 20,
      child: CustomPaint(
        painter: _ListToolIconPainter(),
      ),
    );
  }
}

class _ListToolIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColorStyles.gray2
      ..strokeWidth = 1;

    canvas.drawLine(
      Offset(0, size.height * 0.2),
      Offset(size.width, size.height * 0.2),
      paint,
    );
    canvas.drawLine(
      Offset(0, size.height * 0.5),
      Offset(size.width * 0.85, size.height * 0.5),
      paint,
    );
    canvas.drawLine(
      Offset(0, size.height * 0.8),
      Offset(size.width * 0.75, size.height * 0.8),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ImageOutlineIconPainter extends CustomPainter {
  const _ImageOutlineIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = AppColorStyles.gray2
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeJoin = StrokeJoin.round;

    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(2, 2, size.width - 4, size.height - 4),
      const Radius.circular(6),
    );
    canvas.drawRRect(rect, stroke);

    final circle = Offset(size.width * 0.36, size.height * 0.36);
    canvas.drawCircle(circle, size.width * 0.12, stroke);

    final path = Path()
      ..moveTo(size.width * 0.2, size.height * 0.78)
      ..lineTo(size.width * 0.55, size.height * 0.46)
      ..lineTo(size.width * 0.8, size.height * 0.66);
    canvas.drawPath(path, stroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
