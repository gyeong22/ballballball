import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../utils/image_utils.dart';
import '../community_create_state.dart';

class PhotoSection extends StatelessWidget {
  final CommunityCreateState state;
  final VoidCallback onAddPhoto;
  final VoidCallback onAddMockPhoto;
  final void Function(int index) onRemovePhoto;

  const PhotoSection({
    super.key,
    required this.state,
    required this.onAddPhoto,
    required this.onAddMockPhoto,
    required this.onRemovePhoto,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _buildAddButton(),
            ..._buildThumbnails(),
          ],
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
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
    );
  }

  Widget _buildAddButton() {
    return GestureDetector(
      onTap: onAddPhoto,
      onLongPress: onAddMockPhoto,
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

  List<Widget> _buildThumbnails() {
    return state.blocks.asMap().entries.where((entry) {
      return entry.value is ImageBlock;
    }).map((entry) {
      final index = entry.key;
      final block = entry.value as ImageBlock;
      return _PhotoThumbnail(
        imagePath: block.path,
        onRemove: () => onRemovePhoto(index),
      );
    }).toList();
  }
}

class _PhotoThumbnail extends StatelessWidget {
  final String imagePath;
  final VoidCallback onRemove;

  const _PhotoThumbnail({
    required this.imagePath,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: SizedBox(
            width: 78,
            height: 78,
            child: ImageUtils.buildImageWidget(imagePath, width: 78),
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: GestureDetector(
            onTap: onRemove,
            child: Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: AppColorStyles.black.withValues(alpha: 0.54),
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
  }
}
