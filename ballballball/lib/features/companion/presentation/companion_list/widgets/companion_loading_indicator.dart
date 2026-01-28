import 'package:flutter/material.dart';
import '../../../../../core/theme/app_color_styles.dart';

/// 페이지네이션 로딩 인디케이터
class CompanionLoadingIndicator extends StatelessWidget {
  const CompanionLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(
            AppColorStyles.primary100,
          ),
        ),
      ),
    );
  }
}