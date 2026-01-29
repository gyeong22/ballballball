import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../community_create_state.dart';

class CreateAppBar extends StatelessWidget implements PreferredSizeWidget {
  final CommunityCreateState state;
  final VoidCallback? onBack;
  final VoidCallback? onSubmit;

  const CreateAppBar({
    super.key,
    required this.state,
    this.onBack,
    this.onSubmit,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 1);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColorStyles.white,
      elevation: 0,
      leading: IconButton(
        onPressed: onBack ?? () => Navigator.of(context).pop(),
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
            onTap: state.canSubmit ? onSubmit : null,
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
}
