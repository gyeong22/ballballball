import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/auth/auth_provider.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../chat/presentation/provider/chat_room_provider.dart';
import '../../domain/entity/dutchpay_detail_entity.dart';
import '../../domain/entity/dutchpay_status.dart';
import '../../widgets/dutchpay_action_buttons.dart';
import '../../widgets/dutchpay_amount_header.dart';
import '../../widgets/dutchpay_cancel_dialog.dart';
import '../../widgets/dutchpay_member_list_card.dart';
import '../../widgets/dutchpay_settled_banner.dart';
import '../dutchpay_list/dutchpay_list_provider.dart';
import '../payment/toss_payment_screen.dart';
import 'dutchpay_detail_provider.dart';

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
  ConsumerState<DutchpayDetailScreen> createState() => _DutchpayDetailScreenState();
}

class _DutchpayDetailScreenState extends ConsumerState<DutchpayDetailScreen> {
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    Future.microtask(_initializeScreen);
  }

  void _initializeScreen() {
    final notifier = ref.read(dutchpayDetailNotifierProvider.notifier);
    if (widget.membersFromInput != null) {
      notifier.initFromAmountInput(members: widget.membersFromInput!);
    } else if (widget.dutchpayId != null) {
      notifier.loadDetail(widget.dutchpayId!);
      _startAutoRefresh();
    }
  }

  void _startAutoRefresh() {
    _refreshTimer?.cancel();
    _refreshTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (widget.dutchpayId != null && mounted) {
        final state = ref.read(dutchpayDetailNotifierProvider);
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

    final companionId = widget.companionId ?? detail?.companionId;
    if (companionId != null) {
      ref.watch(chatRoomNotifierProvider(companionId));
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: _buildAppBar(detail, currentUserId),
      body: detail == null
          ? const Center(child: CircularProgressIndicator())
          : _buildBody(state, detail, currentUserId),
    );
  }

  PreferredSizeWidget _buildAppBar(DutchpayDetailEntity? detail, int? currentUserId) {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.chevron_left, color: AppColorStyles.black),
        onPressed: _handleBack,
      ),
      backgroundColor: AppColorStyles.white,
      elevation: 0,
      actions: [
        if (_canCancel(detail, currentUserId))
          TextButton(
            onPressed: () => _handleCancel(detail!),
            child: Text(
              '취소',
              style: PretendardTextStyle.medium(fontSize: 14, color: Colors.red),
            ),
          ),
      ],
    );
  }

  bool _canCancel(DutchpayDetailEntity? detail, int? currentUserId) {
    return detail != null &&
        detail.dutchpayStatus == DutchpayStatus.proceeding &&
        currentUserId != null &&
        detail.createdBy == currentUserId;
  }

  void _handleBack() {
    final detail = ref.read(dutchpayDetailNotifierProvider).detail;
    ref.read(dutchpayListNotifierProvider.notifier).loadDutchpays(
          refresh: true,
          companionId: detail?.companionId,
        );
    Navigator.of(context).pop();
  }

  Widget _buildBody(dynamic state, DutchpayDetailEntity detail, int? currentUserId) {
    return Column(
      children: [
        if (detail.dutchpayStatus == DutchpayStatus.paid)
          DutchpaySettledBanner(dateLabel: _formatDate(_getSettledDate(detail))),
        DutchpayAmountHeader(
          amount: '${_formatAmount(detail.totalAmount)}원',
          dateLabel: '요청일 ${_formatDate(detail.createdAt)}',
          trailing: Image.asset('assets/images/ball_money.png', width: 120, height: 120),
        ),
        DutchpayMemberListCard(
          selectedTabIndex: state.selectedTabIndex,
          unsettledCount: state.unsettledCount,
          settledCount: state.settledCount,
          totalAmount: _currentTabTotal(state, detail),
          payments: state.currentPayments as List<DutchpayPaymentEntity>,
          splits: detail.splits,
          onTabChanged: (index) =>
              ref.read(dutchpayDetailNotifierProvider.notifier).changeTab(index),
          onRefresh: _handleRefresh,
          nicknameResolver: (userId) => _findNickname(userId, currentUserId),
          trailingBuilder: (payment, amount) =>
              _buildTrailingWidget(payment, detail, amount, currentUserId),
        ),
      ],
    );
  }

  String _getSettledDate(DutchpayDetailEntity detail) {
    return detail.settledPayments.isNotEmpty
        ? detail.settledPayments.last.paidAt ?? detail.createdAt
        : detail.createdAt;
  }

  Future<void> _handleRefresh() async {
    if (widget.dutchpayId != null) {
      await ref.read(dutchpayDetailNotifierProvider.notifier).loadDetail(widget.dutchpayId!);
    }
  }

  Widget? _buildTrailingWidget(
    DutchpayPaymentEntity payment,
    DutchpayDetailEntity detail,
    int amount,
    int? currentUserId,
  ) {
    if (!payment.paymentStatus.isUnsettled) return null;

    if (currentUserId != null && payment.userId == currentUserId) {
      return DutchpayPayButton(onPressed: () => _handlePayment(detail, amount));
    }
    return DutchpayNotifyButton(onPressed: () {});
  }

  Future<void> _handlePayment(DutchpayDetailEntity detail, int amount) async {
    final success = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => TossPaymentScreen(dutchpayId: detail.dutchpayId, amount: amount),
      ),
    );
    if (success == true && mounted) {
      await ref.read(dutchpayDetailNotifierProvider.notifier).loadDetail(detail.dutchpayId);
    }
  }

  Future<void> _handleCancel(DutchpayDetailEntity detail) async {
    final confirmed = await DutchpayCancelDialog.show(context);
    if (confirmed != true || !mounted) return;

    final success = await ref
        .read(dutchpayDetailNotifierProvider.notifier)
        .cancelDutchpay(cancelReason: '사용자 요청');

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('결제가 취소되었습니다.')),
      );
      if (widget.dutchpayId != null) {
        await ref.read(dutchpayDetailNotifierProvider.notifier).loadDetail(widget.dutchpayId!);
      }
    } else {
      _handleCancelFailure();
    }
  }

  void _handleCancelFailure() {
    final state = ref.read(dutchpayDetailNotifierProvider);
    if (state.hasFailedRefunds) {
      _handleRefundRetry();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('취소 실패: ${state.errorMessage ?? "알 수 없는 오류"}')),
      );
    }
  }

  Future<void> _handleRefundRetry() async {
    final state = ref.read(dutchpayDetailNotifierProvider);
    final retry = await DutchpayRefundRetryDialog.show(
      context,
      failedCount: state.refundSummary?.failedCount ?? 0,
    );

    if (retry != true) {
      ref.read(dutchpayDetailNotifierProvider.notifier).clearRefundSummary();
      return;
    }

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
      final newState = ref.read(dutchpayDetailNotifierProvider);
      if (newState.hasFailedRefunds) _handleRefundRetry();
    }
  }

  int _currentTabTotal(dynamic state, DutchpayDetailEntity detail) {
    final payments = state.currentPayments as List<DutchpayPaymentEntity>;
    return payments.fold(0, (sum, p) {
      final split = detail.splits.firstWhere(
        (s) => s.userId == p.userId,
        orElse: () => const DutchpaySplitEntity(userId: 0, amount: 0),
      );
      return sum + split.amount;
    });
  }

  String _findNickname(int userId, int? currentUserId) {
    if (widget.membersFromInput != null) {
      final found = widget.membersFromInput!.where((m) => m.userId == userId);
      if (found.isNotEmpty) return found.first.nickname;
    }

    if (currentUserId != null && userId == currentUserId) return '나';

    final companionId = widget.companionId ??
        ref.read(dutchpayDetailNotifierProvider).detail?.companionId;
    if (companionId != null) {
      final chatRoomState = ref.read(chatRoomNotifierProvider(companionId));
      final nickname = chatRoomState.maybeWhen(
        loaded: (room, _, __) {
          final participant = room.participants.where((p) => int.tryParse(p.id) == userId);
          return participant.isNotEmpty ? participant.first.nickname : null;
        },
        orElse: () => null,
      );
      if (nickname != null) return nickname;
    }

    return '멤버 $userId';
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
