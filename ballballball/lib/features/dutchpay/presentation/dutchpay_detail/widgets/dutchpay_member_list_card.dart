import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../../domain/entity/dutchpay_detail_entity.dart';
import 'dutchpay_payment_tile.dart';
import 'dutchpay_status_tab.dart';

/// 멤버 리스트 카드 위젯 (탭 + 총액 + 리스트)
class DutchpayMemberListCard extends StatelessWidget {
  final int selectedTabIndex;
  final int unsettledCount;
  final int settledCount;
  final int totalAmount;
  final List<DutchpayPaymentEntity> payments;
  final List<DutchpaySplitEntity> splits;
  final ValueChanged<int> onTabChanged;
  final Future<void> Function() onRefresh;
  final String Function(int userId) nicknameResolver;
  final String? Function(int userId) profileImageUrlResolver;
  final Widget? Function(DutchpayPaymentEntity payment, int amount) trailingBuilder;

  const DutchpayMemberListCard({
    super.key,
    required this.selectedTabIndex,
    required this.unsettledCount,
    required this.settledCount,
    required this.totalAmount,
    required this.payments,
    required this.splits,
    required this.onTabChanged,
    required this.onRefresh,
    required this.nicknameResolver,
    required this.profileImageUrlResolver,
    required this.trailingBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: AppColorStyles.white,
          boxShadow: [
            BoxShadow(
              color: AppColorStyles.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  DutchpayStatusTab(
                    selectedIndex: selectedTabIndex,
                    tabs: [
                      DutchpayTabItem(label: '미결제', count: unsettledCount),
                      DutchpayTabItem(label: '결제완료', count: settledCount),
                    ],
                    onTabChanged: onTabChanged,
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColorStyles.primary100.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '총 ${_formatAmount(totalAmount)}원',
                      style: PretendardTextStyle.medium(
                        fontSize: 13,
                        color: AppColorStyles.primary100,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, thickness: 1, color: Color(0xFFE5E4E4)),
            Expanded(
              child: payments.isEmpty
                  ? Center(
                      child: Text(
                        selectedTabIndex == 0
                            ? '미결제 인원이 없습니다.'
                            : '결제 완료 인원이 없습니다.',
                        style: PretendardTextStyle.regular(
                          fontSize: 14,
                          color: const Color(0xFFB0B0B0),
                        ),
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: onRefresh,
                      child: ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        itemCount: payments.length,
                        itemBuilder: (context, index) {
                          final payment = payments[index];
                          final split = splits.firstWhere(
                            (s) => s.userId == payment.userId,
                            orElse: () => const DutchpaySplitEntity(userId: 0, amount: 0),
                          );
                          final nickname = nicknameResolver(payment.userId);
                          final profileImageUrl = profileImageUrlResolver(payment.userId);
                          return DutchpayPaymentTile(
                            nickname: nickname,
                            profileImageUrl: profileImageUrl,
                            amount: '${_formatAmount(split.amount)}원',
                            dateLabel: payment.paymentStatus.isPaid && payment.paidAt != null
                                ? _formatShortDate(payment.paidAt!)
                                : null,
                            trailing: trailingBuilder(payment, split.amount),
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatAmount(int amount) {
    final str = amount.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) buffer.write(',');
      buffer.write(str[i]);
    }
    return buffer.toString();
  }

  String _formatShortDate(String isoDate) {
    try {
      DateTime dt;
      // +09:00 같은 오프셋이 있으면 해당 시간을 그대로 표시 (이미 KST)
      final offsetMatch = RegExp(r'[+-]\d{2}:\d{2}$').firstMatch(isoDate);
      if (offsetMatch != null) {
        dt = DateTime.parse(isoDate.substring(0, offsetMatch.start));
      } else if (isoDate.endsWith('Z')) {
        // UTC → 로컬 변환
        dt = DateTime.parse(isoDate).toLocal();
      } else {
        // 타임존 정보 없으면 UTC로 간주
        dt = DateTime.parse('${isoDate}Z').toLocal();
      }
      const weekdays = ['월', '화', '수', '목', '금', '토', '일'];
      final wd = weekdays[dt.weekday - 1];
      return '${dt.year.toString().substring(2)}. ${dt.month.toString().padLeft(2, '0')}. ${dt.day.toString().padLeft(2, '0')}.($wd) ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
    } catch (_) {
      return isoDate;
    }
  }
}
