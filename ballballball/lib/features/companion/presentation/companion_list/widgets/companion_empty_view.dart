// lib/features/companion/presentation/companion_list/widgets/companion_empty_view.dart

import 'package:flutter/material.dart';
import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';

/// 빈 화면 위젯
class CompanionEmptyView extends StatelessWidget {
  const CompanionEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.people_outline,
            size: 64,
            color: AppColorStyles.gray3,
          ),
          const SizedBox(height: 16),
          Text(
            '동행 모집글이 없습니다',
            style: PretendardTextStyle.semiBold(
              fontSize: 16,
              color: AppColorStyles.gray1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '첫 번째 동행 모집글을 작성해보세요',
            style: PretendardTextStyle.regular(
              fontSize: 14,
              color: AppColorStyles.gray2,
            ),
          ),
        ],
      ),
    );
  }
}