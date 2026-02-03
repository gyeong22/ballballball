import 'package:flutter/material.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../shared/widgets/buttons/outline_button.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';

class PaymentFailScreen extends StatelessWidget {
  final String? errorMessage;
  final VoidCallback? onRetry;

  const PaymentFailScreen({
    super.key,
    this.errorMessage,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorStyles.white,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 2),
            // X 아이콘
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: Color(0xFFFF6B6B),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.close,
                size: 48,
                color: AppColorStyles.white,
              ),
            ),
            const SizedBox(height: 32),
            // 메인 텍스트
            Text(
              '결제에 실패했어요',
              style: KBODiaGothicTextStyle.medium(
                fontSize: 24,
                color: AppColorStyles.black,
              ),
            ),
            if (errorMessage != null) ...[
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  errorMessage!,
                  textAlign: TextAlign.center,
                  style: PretendardTextStyle.regular(
                    fontSize: 14,
                    color: const Color(0xFF7D7D7D),
                  ),
                ),
              ),
            ],
            const Spacer(flex: 3),
            // 하단 버튼
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Expanded(
                    child: OutlineButton(
                      text: '닫기',
                      onPressed: () {
                        Navigator.of(context).pop(false);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: PrimaryButton(
                      text: '다시 시도',
                      onPressed: () {
                        Navigator.of(context).pop(true); // true = 다시 시도
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
