import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/providers/dio_provider.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../data/data_source/mock_community_data_source.dart';
import '../../domain/entity/community_post_entity.dart';
import 'community_create_provider.dart';
import 'widgets/content_blocks_editor.dart';
import 'widgets/create_app_bar.dart';
import 'widgets/photo_section.dart';
import 'widgets/title_field.dart';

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

  void _showImageLimitDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: const Text(
          '이미지 업로드는 한 번에 5개까지 가능합니다.',
          textAlign: TextAlign.center,
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('확인'),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickImage() async {
    final currentCount = ref.read(communityCreateNotifierProvider).images.length;
    final remaining = 5 - currentCount;

    if (remaining <= 0) {
      if (mounted) _showImageLimitDialog();
      return;
    }

    final List<XFile> images = await _imagePicker.pickMultiImage(
      imageQuality: 80,
      limit: remaining,
    );

    if (images.isEmpty) return;

    // 선택한 이미지가 남은 개수보다 많으면 에러
    if (images.length > remaining) {
      if (mounted) _showImageLimitDialog();
      return;
    }

    // 총 개수가 5개 초과하면 에러
    if (currentCount + images.length > 5) {
      if (mounted) _showImageLimitDialog();
      return;
    }

    for (final image in images) {
      try {
        final bytes = await image.readAsBytes();
        final mimeType = image.mimeType ?? 'image/jpeg';

        // 1. Presigned URL 발급
        final dio = ref.read(dioProvider);
        final presignResponse = await dio.post(
          '/api/v1/files/presign-put',
          data: {
            'contentType': mimeType,
            'folder': 'post',
          },
        );

        final presignData = presignResponse.data['data'];
        final String key = presignData['key'];
        final String uploadUrl = presignData['uploadUrl'];

        // 2. S3에 직접 업로드
        final uploadDio = Dio();
        await uploadDio.put(
          uploadUrl,
          data: Stream.fromIterable([bytes]),
          options: Options(
            headers: {
              'Content-Type': mimeType,
              'Content-Length': bytes.length,
            },
          ),
        );

        // 3. S3 key로 이미지 삽입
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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              TitleField(
                controller: _titleController,
                onChanged: ref
                    .read(communityCreateNotifierProvider.notifier)
                    .updateTitle,
              ),
              const Divider(color: AppColorStyles.gray4, height: 1),
              const SizedBox(height: 10),
              ContentBlocksEditor(
                blocks: state.blocks,
                getController: _getController,
                getFocusNode: _getFocusNode,
                onBlockTextChanged: ref
                    .read(communityCreateNotifierProvider.notifier)
                    .updateBlockText,
                onBlockTapped: (index) => _activeBlockIndex = index,
              ),
              const SizedBox(height: 36),
              const Divider(color: AppColorStyles.gray4, height: 1),
              const SizedBox(height: 8),
              PhotoSection(
                state: state,
                onAddPhoto: _pickImage,
                onAddMockPhoto: _addMockImage,
                onRemovePhoto: _handleRemovePhoto,
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
