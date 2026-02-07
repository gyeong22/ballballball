import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../data/data_source/mock_community_data_source.dart';
import '../../data/repository/image_upload_repository.dart';
import '../../domain/entity/community_post_entity.dart';
import 'community_create_provider.dart';
import 'widgets/create_app_bar.dart';
import 'widgets/create_body.dart';
import 'widgets/image_limit_dialog.dart';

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
      _initializeState();
    });
  }

  void _initializeState() {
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
          ref
              .read(communityCreateNotifierProvider.notifier)
              .setActiveBlock(index);
        }
      });
    }
    return _blockFocusNodes[index]!;
  }


  Future<void> _pickImage() async {
    final currentCount = ref.read(communityCreateNotifierProvider).images.length;
    final remaining = 5 - currentCount;

    if (remaining <= 0) {
      if (mounted) ImageLimitDialog.show(context);
      return;
    }

    final List<XFile> images = await _imagePicker.pickMultiImage(
      imageQuality: 80,
      limit: remaining,
    );

    if (images.isEmpty) return;

    if (images.length > remaining) {
      if (mounted) ImageLimitDialog.show(context);
      return;
    }

    if (currentCount + images.length > 5) {
      if (mounted) ImageLimitDialog.show(context);
      return;
    }

    for (final image in images) {
      try {
        final key = await ref
            .read(imageUploadRepositoryProvider)
            .uploadImage(image, folder: 'post');
        _insertImage(key);
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('이미지 업로드 실패: $e')),
          );
        }
      }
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

  void _handleRemovePhoto(int index) {
    ref.read(communityCreateNotifierProvider.notifier).removeBlock(index);
    _blockControllers.clear();
    _blockFocusNodes.clear();
  }

  Future<void> _handleSubmit() async {
    final success =
        await ref.read(communityCreateNotifierProvider.notifier).submit();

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
      appBar: CreateAppBar(
        state: state,
        onSubmit: _handleSubmit,
      ),
      body: CreateBody(
        titleController: _titleController,
        onTitleChanged: ref
            .read(communityCreateNotifierProvider.notifier)
            .updateTitle,
        onAddPhoto: _pickImage,
        onAddMockPhoto: _addMockImage,
        onRemovePhoto: _handleRemovePhoto,
        getController: _getController,
        getFocusNode: _getFocusNode,
        onBlockTapped: (index) => _activeBlockIndex = index,
      ),
    );
  }
}
