import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';

class ProfileImageSection extends StatelessWidget {
  final ImageProvider? imageProvider;
  final bool isUploading;
  final VoidCallback onChangePhoto;

  const ProfileImageSection({
    super.key,
    required this.imageProvider,
    required this.isUploading,
    required this.onChangePhoto,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 96,
        height: 92,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 96,
              height: 92,
              decoration: BoxDecoration(
                color: const Color(0xFFF9F9F9),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.25),
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                ],
                image: imageProvider != null
                    ? DecorationImage(
                        image: imageProvider!,
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: imageProvider == null
                  ? const Icon(
                      Icons.person,
                      color: AppColorStyles.gray3,
                      size: 36,
                    )
                  : null,
            ),
            Positioned(
              right: -2,
              bottom: -2,
              child: InkWell(
                onTap: isUploading ? null : onChangePhoto,
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  width: 25,
                  height: 25,
                  decoration: BoxDecoration(
                    color: AppColorStyles.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFE5E5E5),
                      width: 0.2,
                    ),
                  ),
                  child: isUploading
                      ? const Padding(
                          padding: EdgeInsets.all(4),
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(
                          Icons.photo_camera_outlined,
                          size: 14,
                          color: Color(0xFF727272),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
