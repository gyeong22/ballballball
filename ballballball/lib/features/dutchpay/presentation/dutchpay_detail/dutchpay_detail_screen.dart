import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/auth/auth_provider.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../chat/presentation/provider/chat_room_provider.dart';
import '../../domain/entity/dutchpay_detail_entity.dart';
import '../../domain/entity/dutchpay_status.dart';
import '../../widgets/dutchpay_amount_header.dart';
import '../../widgets/dutchpay_payment_tile.dart';
import '../../widgets/dutchpay_status_tab.dart';
import '../dutchpay_list/dutchpay_list_provider.dart';
import 'dutchpay_detail_provider.dart';
import 'toss_payment_screen.dart';

class DutchpayDetailScreen extends ConsumerStatefulWidget {
  final List<({int userId, String nickname, String? profileImageUrl, int amount})>? membersFromInput;
  final int? dutchpayId;
  final int? companionId;

  const DutchpayDetailScreen({
    super.key,
    this.membersFromInput,
    this.dutchpayId,
    this.companionId,
  });

  @override
  ConsumerState<DutchpayDetailScreen> createState() =>
      _DutchpayDetailScreenState();
}

class _DutchpayDetailScreenState extends ConsumerState<DutchpayDetailScreen> {
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final notifier = ref.read(dutchpayDetailNotifierProvider.notifier);
      if (widget.membersFromInput != null) {
        notifier.initFromAmountInput(members: widget.membersFromInput!);
      } else if (widget.dutchpayId != null) {
        notifier.loadDetail(widget.dutchpayId!);
        // 5초마다 자동 새로고침 (진행중인 경우만)
        _startAutoRefresh();
      }
    });
  }

  void _startAutoRefresh() {
    _refreshTimer?.cancel();
    _refreshTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (widget.dutchpayId != null && mounted) {
        final state = ref.read(dutchpayDetailNotifierProvider);
        // 정산완료/취소가 아닌 경우만 새로고침
        final status = state.detail?.dutchpayStatus;
        if (status == null || status == DutchpayStatus.proceeding) {
          ref.read(dutchpayDetailNotifierProvider.notifier).loadDetail(widget.dutchpayId!);
        }
      }
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(dutchpayDetailNotifierProvider);
    final detail = state.detail;
    final authState = ref.watch(authNotifierProvider);
    final currentUserId = authState.valueOrNull?.userId;

    // 채팅방 데이터 로드 (닉네임 표시용)
    final companionId = widget.companionId ?? detail?.companionId;
    if (companionId != null) {
      ref.watch(chatRoomNotifierProvider(companionId));
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: AppColorStyles.black),
          onPressed: () {
            ref.read(dutchpayListNotifierProvider.notifier).loadDutchpays(
                  refresh: true,
                  companionId: detail?.companionId,
                );
            Navigator.of(context).pop();
          },
        ),
        backgroundColor: AppColorStyles.white,
        elevation: 0,
        actions: [
          // 진행중인 정산만 취소 가능 (생성자만)
          if (detail != null &&
              detail.dutchpayStatus == DutchpayStatus.proceeding &&
              currentUserId != null &&
              detail.createdBy == currentUserId)
            TextButton(
              onPressed: () => _showCancelDialog(detail),
              child: Text(
                '취소',
                style: PretendardTextStyle.medium(
                  fontSize: 14,
                  color: Colors.red,
                ),
              ),
            ),
        ],
      ),
      body: detail == null
          ? const Center(child: CircularProgressIndicator())
          : _buildBody(state, detail, currentUserId),
    );
  }

  Widget _buildBody(
    dynamic state,
    DutchpayDetailEntity detail,
    int? currentUserId,
  ) {
    return Column(
      children: [
        // 정산완료 배너
        if (detail.dutchpayStatus == DutchpayStatus.paid)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 10),
            color: const Color(0xFFE8E8E8),
            child: Center(
              child: Text(
                '정산완료 ${_formatDate(detail.settledPayments.isNotEmpty ? detail.settledPayments.last.paidAt ?? detail.createdAt : detail.createdAt)}',
                style: PretendardTextStyle.medium(
                  fontSize: 13,
                  color: const Color(0xFF7D7D7D),
                ),
              ),
            ),
          ),
        DutchpayAmountHeader(
          amount: '${_formatAmount(detail.totalAmount)}원',
          dateLabel: '요청일 ${_formatDate(detail.createdAt)}',
          trailing: Image.asset(
            'assets/images/ball_money.png',
            width: 120,
            height: 120,
          ),
        ),
        // 멤버 리스트 카드
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: AppColorStyles.white,
              borderRadius: BorderRadius.circular(20),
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
                  padding: const EdgeInsets.only(top: 8),
                  child: DutchpayStatusTab(
                    selectedIndex: state.selectedTabIndex,
                    tabs: [
                      DutchpayTabItem(label: '미결제', count: state.unsettledCount),
                      DutchpayTabItem(label: '결제완료', count: state.settledCount),
                    ],
                    onTabChanged: (index) => ref
                        .read(dutchpayDetailNotifierProvider.notifier)
                        .changeTab(index),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColorStyles.primary100.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '총 ${_formatAmount(_currentTabTotal(state, detail))}원',
                          style: PretendardTextStyle.medium(
                            fontSize: 13,
                            color: AppColorStyles.primary100,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1, color: Color(0xFFF0F0F0)),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      if (widget.dutchpayId != null) {
                        await ref
                            .read(dutchpayDetailNotifierProvider.notifier)
                            .loadDetail(widget.dutchpayId!);
                      }
                    },
                    child: ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: state.currentPayments.length,
                    itemBuilder: (context, index) {
                      final payment = state.currentPayments[index] as DutchpayPaymentEntity;
                      final split = detail.splits.firstWhere(
                        (s) => s.userId == payment.userId,
                        orElse: () =>
                            const DutchpaySplitEntity(userId: 0, amount: 0),
                      );
                      final nickname = _findNickname(payment.userId, currentUserId);
                      return DutchpayPaymentTile(
                        nickname: nickname,
                        amount: '${_formatAmount(split.amount)}원',
                        dateLabel: payment.paymentStatus.isPaid && payment.paidAt != null
                            ? _formatShortDate(payment.paidAt!)
                            : null,
                        trailing: payment.paymentStatus.isUnsettled
                            ? (currentUserId != null &&
                                    payment.userId == currentUserId
                                ? _buildTransferButton(detail, split.amount)
                                : _buildNotifyButton())
                            : null,
                      );
                    },
                    ),
                  ),
                ),
              ],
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

  String _findNickname(int userId, int? currentUserId) {
    // 1. membersFromInput에서 찾기 (금액 입력 화면에서 넘어온 경우)
    if (widget.membersFromInput != null) {
      final found = widget.membersFromInput!.where((m) => m.userId == userId);
      if (found.isNotEmpty) return found.first.nickname;
    }

    // 2. 현재 사용자인 경우 "나"로 표시
    if (currentUserId != null && userId == currentUserId) return '나';

    // 3. companionId로 채팅방 참가자에서 닉네임 찾기
    final companionId = widget.companionId ??
        ref.read(dutchpayDetailNotifierProvider).detail?.companionId;
    if (companionId != null) {
      final chatRoomState = ref.read(chatRoomNotifierProvider(companionId));
      final nickname = chatRoomState.maybeWhen(
        loaded: (room, _, __) {
          final participant = room.participants.where(
            (p) => int.tryParse(p.id) == userId,
          );
          if (participant.isNotEmpty) return participant.first.nickname;
          return null;
        },
        orElse: () => null,
      );
      if (nickname != null) return nickname;
    }

    return '멤버 $userId';
  }

  Widget _buildNotifyButton() {
    return SizedBox(
      height: 36,
      child: OutlinedButton(
        onPressed: () {
          // TODO: 알림 전송
        },
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: AppColorStyles.primary100.withValues(alpha: 0.5)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20),
        ),
        child: Text(
          '알리기',
          style: PretendardTextStyle.medium(
            fontSize: 13,
            color: AppColorStyles.primary100,
          ),
        ),
      ),
    );
  }

  Widget _buildTransferButton(DutchpayDetailEntity detail, int amount) {
    return SizedBox(
      height: 36,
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
          // 결제 성공 시 서버에서 최신 데이터 다시 로드
          if (success == true && mounted) {
            await ref
                .read(dutchpayDetailNotifierProvider.notifier)
                .loadDetail(detail.dutchpayId);
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColorStyles.primary100,
          foregroundColor: AppColorStyles.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          elevation: 0,
        ),
        child: Text(
          '결제하기',
          style: PretendardTextStyle.semiBold(
            fontSize: 13,
            color: AppColorStyles.white,
          ),
        ),
      ),
    );
  }

  void _showCancelDialog(DutchpayDetailEntity detail) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          '결제 취소',
          style: KBODiaGothicTextStyle.medium(fontSize: 18, color: AppColorStyles.black),
        ),
        content: Text(
          '더치페이를 취소하시겠습니까?\n이미 결제한 인원에게는 환불이 진행됩니다.',
          style: PretendardTextStyle.regular(fontSize: 14, color: AppColorStyles.black),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              '아니오',
              style: PretendardTextStyle.medium(fontSize: 14, color: AppColorStyles.gray2),
            ),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              final success = await ref
                  .read(dutchpayDetailNotifierProvider.notifier)
                  .cancelDutchpay(cancelReason: '사용자 요청');

              if (!mounted) return;

              if (success) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('결제가 취소되었습니다.')),
                );
                // 서버에서 최신 데이터 다시 로드
                if (widget.dutchpayId != null) {
                  await ref
                      .read(dutchpayDetailNotifierProvider.notifier)
                      .loadDetail(widget.dutchpayId!);
                }
              } else {
                // 환불 실패 건이 있는 경우
                final state = ref.read(dutchpayDetailNotifierProvider);
                if (state.hasFailedRefunds) {
                  _showRefundRetryDialog();
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('취소 실패: ${state.errorMessage ?? "알 수 없는 오류"}')),
                  );
                }
              }
            },
            child: Text(
              '취소하기',
              style: PretendardTextStyle.medium(fontSize: 14, color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  void _showRefundRetryDialog() {
    final state = ref.read(dutchpayDetailNotifierProvider);
    final refundSummary = state.refundSummary;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(
          '환불 실패',
          style: KBODiaGothicTextStyle.medium(fontSize: 18, color: AppColorStyles.black),
        ),
        content: Text(
          '${refundSummary?.failedCount ?? 0}건의 환불이 실패했습니다.\n재시도 하시겠습니까?',
          style: PretendardTextStyle.regular(fontSize: 14, color: AppColorStyles.black),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(dutchpayDetailNotifierProvider.notifier).clearRefundSummary();
            },
            child: Text(
              '나중에',
              style: PretendardTextStyle.medium(fontSize: 14, color: AppColorStyles.gray2),
            ),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              final success = await ref
                  .read(dutchpayDetailNotifierProvider.notifier)
                  .retryRefund(cancelReason: '재시도');

              if (!mounted) return;

              if (success) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('환불이 완료되었습니다.')),
                );
                ref.read(dutchpayDetailNotifierProvider.notifier).clearRefundSummary();
              } else {
                // 여전히 실패 건이 있으면 다시 다이얼로그 표시
                final newState = ref.read(dutchpayDetailNotifierProvider);
                if (newState.hasFailedRefunds) {
                  _showRefundRetryDialog();
                }
              }
            },
            child: Text(
              '재시도',
              style: PretendardTextStyle.medium(fontSize: 14, color: AppColorStyles.primary100),
            ),
          ),
        ],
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
