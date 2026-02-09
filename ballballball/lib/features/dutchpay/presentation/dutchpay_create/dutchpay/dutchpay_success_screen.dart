import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../../../../shared/widgets/buttons/outline_button.dart';
import '../../../../../shared/widgets/buttons/primary_button.dart';
import '../../dutchpay_detail/dutchpay_detail_screen.dart';
import '../../dutchpay_list/dutchpay_list_provider.dart';
import '../../dutchpay_list/dutchpay_list_screen.dart';

class DutchpaySuccessScreen extends ConsumerWidget {
  final int dutchpayId;
  final int companionId;
  final int roomId;

  const DutchpaySuccessScreen({
    super.key,
    required this.dutchpayId,
    required this.companionId,
    required this.roomId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
              '동행에게',
              style: KBODiaGothicTextStyle.medium(
                fontSize: 24,
                color: AppColorStyles.black,
              ),
            ),
            Text(
              '결제 요청을 보냈어요',
              style: KBODiaGothicTextStyle.medium(
                fontSize: 24,
                color: AppColorStyles.black,
              ),
            ),
            const Spacer(flex: 3),
            // 안내 텍스트
            Text(
              '결제 요청이 잘 갔는지 바로 확인해 보세요!',
              style: PretendardTextStyle.medium(
                fontSize: 13,
                color: AppColorStyles.black,
              ),
            ),
            const SizedBox(height: 16),
            // 하단 버튼들
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Expanded(
                    child: OutlineButton(
                      text: '결제 내역 보기',
                      onPressed: () {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (_) => DutchpayDetailScreen(
                              dutchpayId: dutchpayId,
                              companionId: companionId,
                            ),
                          ),
                          (route) => route.isFirst,
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: PrimaryButton(
                      text: '확인',
                      onPressed: () {
                        ref.read(dutchpayListNotifierProvider.notifier).loadDutchpays(
                              refresh: true,
                              companionId: companionId,
                            );
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (_) => DutchpayListScreen(
                              companionId: companionId,
                              roomId: roomId,
                            ),
                          ),
                          (route) => route.isFirst,
                        );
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
