import 'package:flutter/material.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';

class PaymentSuccessScreen extends StatelessWidget {
  final int dutchpayId;

  const PaymentSuccessScreen({
    super.key,
    required this.dutchpayId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorStyles.white,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 2),
            // 체크 아이콘
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: AppColorStyles.primary100,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check,
                size: 48,
                color: AppColorStyles.white,
              ),
            ),
            const SizedBox(height: 32),
            // 메인 텍스트
            Text(
              '결제를 완료했어요',
              style: KBODiaGothicTextStyle.medium(
                fontSize: 24,
                color: AppColorStyles.black,
              ),
            ),
            const Spacer(flex: 3),
            // 하단 버튼
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                child: PrimaryButton(
                  text: '확인',
                  onPressed: () {
                    // 결제 화면과 성공 화면 모두 pop하고 상세 화면으로 돌아감
                    Navigator.of(context).pop(true);
                  },
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
