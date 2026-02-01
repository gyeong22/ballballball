import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../domain/entity/dutchpay_detail_entity.dart';
import '../../widgets/dutchpay_amount_header.dart';
import '../../widgets/dutchpay_payment_tile.dart';
import '../../widgets/dutchpay_status_tab.dart';
import '../dutchpay_list/dutchpay_list_provider.dart';
import 'dutchpay_detail_provider.dart';
import 'toss_payment_screen.dart';

class DutchpayDetailScreen extends ConsumerStatefulWidget {
  final List<({int userId, String nickname, String? profileImageUrl, int amount})>? membersFromInput;
  final int? dutchpayId;

  const DutchpayDetailScreen({
    super.key,
    this.membersFromInput,
    this.dutchpayId,
  });

  @override
  ConsumerState<DutchpayDetailScreen> createState() =>
      _DutchpayDetailScreenState();
}

class _DutchpayDetailScreenState extends ConsumerState<DutchpayDetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final notifier = ref.read(dutchpayDetailNotifierProvider.notifier);
      if (widget.membersFromInput != null) {
        notifier.initFromAmountInput(members: widget.membersFromInput!);
      } else if (widget.dutchpayId != null) {
        notifier.loadDetail(widget.dutchpayId!);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(dutchpayDetailNotifierProvider);
    final detail = state.detail;

    return Scaffold(
      backgroundColor: const Color(0xFFEDEDED),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: AppColorStyles.black),
          onPressed: () {
            ref.read(dutchpayListNotifierProvider.notifier).loadDutchpays(refresh: true);
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          '상세내역',
          style: KBODiaGothicTextStyle.medium(
            fontSize: 15,
            color: AppColorStyles.black,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColorStyles.white,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: const Color(0xFFD8D8D8),
            height: 1,
          ),
        ),
      ),
      body: detail == null
          ? const Center(child: CircularProgressIndicator())
          : _buildBody(state, detail),
    );
  }

  Widget _buildBody(dynamic state, DutchpayDetailEntity detail) {
    return Column(
      children: [
        DutchpayAmountHeader(
          amount: '${_formatAmount(detail.totalAmount)}원',
          dateLabel: '요청일 ${_formatDate(detail.createdAt)}',
        ),
        const SizedBox(height: 8),
        Container(
          color: AppColorStyles.white,
          child: Column(
            children: [
              DutchpayStatusTab(
                selectedIndex: state.selectedTabIndex,
                tabs: [
                  DutchpayTabItem(label: '미정산', count: state.unsettledCount),
                  DutchpayTabItem(label: '정산완료', count: state.settledCount),
                ],
                onTabChanged: (index) => ref
                    .read(dutchpayDetailNotifierProvider.notifier)
                    .changeTab(index),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 17, vertical: 10),
                child: Row(
                  children: [
                    Text(
                      '총 ${_formatAmount(_currentTabTotal(state, detail))}원',
                      style: KBODiaGothicTextStyle.medium(
                        fontSize: 13,
                        color: const Color(0xFF969696),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            color: AppColorStyles.white,
            child: ListView.builder(
              itemCount: state.currentPayments.length,
              itemBuilder: (context, index) {
                final payment = state.currentPayments[index] as DutchpayPaymentEntity;
                final split = detail.splits.firstWhere(
                  (s) => s.userId == payment.userId,
                  orElse: () =>
                      const DutchpaySplitEntity(userId: 0, amount: 0),
                );
                final nickname = _findNickname(payment.userId);
                return DutchpayPaymentTile(
                  nickname: nickname,
                  amount: '${_formatAmount(split.amount)}원',
                  dateLabel: payment.paymentStatus.isPaid && payment.paidAt != null
                      ? _formatShortDate(payment.paidAt!)
                      : null,
                  trailing: payment.paymentStatus.isUnsettled
                      ? (payment.userId == detail.me.userId
                          ? _buildTransferButton(detail, split.amount)
                          : _buildNotifyButton())
                      : null,
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  int _currentTabTotal(dynamic state, DutchpayDetailEntity detail) {
    final payments = state.currentPayments as List<DutchpayPaymentEntity>;
    int total = 0;
    for (final p in payments) {
      final split = detail.splits.firstWhere(
        (s) => s.userId == p.userId,
        orElse: () => const DutchpaySplitEntity(userId: 0, amount: 0),
      );
      total += split.amount;
    }
    return total;
  }

  static const _mockNicknames = {
    3: '야구러버',
    7: '집중력박살',
    9: '만다린',
  };

  String _findNickname(int userId) {
    if (widget.membersFromInput != null) {
      final found = widget.membersFromInput!.where((m) => m.userId == userId);
      if (found.isNotEmpty) return found.first.nickname;
    }
    return _mockNicknames[userId] ?? '멤버 $userId';
  }

  Widget _buildNotifyButton() {
    return SizedBox(
      height: 32,
      child: OutlinedButton(
        onPressed: () {
          // TODO: 알림 전송
        },
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFFD8D8D8)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        child: Text(
          '알리기',
          style: KBODiaGothicTextStyle.medium(
            fontSize: 13,
            color: const Color(0xFF7D7D7D),
          ),
        ),
      ),
    );
  }

  Widget _buildTransferButton(DutchpayDetailEntity detail, int amount) {
    return SizedBox(
      height: 32,
      child: ElevatedButton(
        onPressed: () async {
          final success = await Navigator.of(context).push<bool>(
            MaterialPageRoute(
              builder: (_) => TossPaymentScreen(
                dutchpayId: detail.dutchpayId,
                amount: amount,
              ),
            ),
          );
          // 결제 성공 시 로컬 상태 업데이트 (미정산→정산완료)
          if (success == true && mounted) {
            ref
                .read(dutchpayDetailNotifierProvider.notifier)
                .markMyPaymentDone();
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColorStyles.primary100,
          foregroundColor: AppColorStyles.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          elevation: 0,
        ),
        child: Text(
          '송금',
          style: KBODiaGothicTextStyle.medium(
            fontSize: 13,
            color: AppColorStyles.white,
          ),
        ),
      ),
    );
  }

  String _formatShortDate(String isoDate) {
    try {
      final dt = DateTime.parse(isoDate);
      const weekdays = ['월', '화', '수', '목', '금', '토', '일'];
      final wd = weekdays[dt.weekday - 1];
      return '${dt.year.toString().substring(2)}. ${dt.month.toString().padLeft(2, '0')}. ${dt.day.toString().padLeft(2, '0')}.($wd) ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
    } catch (_) {
      return isoDate;
    }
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

  String _formatDate(String isoDate) {
    try {
      final dt = DateTime.parse(isoDate);
      const weekdays = ['월', '화', '수', '목', '금', '토', '일'];
      final wd = weekdays[dt.weekday - 1];
      return '${dt.year}.${dt.month.toString().padLeft(2, '0')}.${dt.day.toString().padLeft(2, '0')}($wd) ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
    } catch (_) {
      return isoDate;
    }
  }
}
