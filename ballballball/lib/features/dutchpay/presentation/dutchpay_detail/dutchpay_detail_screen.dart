import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_fonts.dart';
import '../../../../shared/widgets/app_bar/custom_app_bar.dart';
import '../../../chat/presentation/provider/chat_room_provider.dart';
import '../../domain/entity/dutchpay_detail_entity.dart';
import '../../domain/entity/dutchpay_status.dart';
import '../../widgets/dutchpay_back_button.dart';
import 'widgets/dutchpay_action_buttons.dart';
import 'widgets/dutchpay_amount_header.dart';
import 'widgets/dutchpay_cancel_dialog.dart';
import 'widgets/dutchpay_member_list_card.dart';
import '../dutchpay_list/dutchpay_list_provider.dart';
import '../payment/toss_payment_screen.dart';
import 'dutchpay_detail_provider.dart';
import 'dutchpay_detail_state.dart';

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
      notifier.loadDetail(widget.dutchpayId!, companionId: widget.companionId);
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
          ref.read(dutchpayDetailNotifierProvider.notifier).loadDetail(
                widget.dutchpayId!,
                companionId: widget.companionId,
              );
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

    // 채팅방 로드 시 닉네임 및 프로필 이미지 캐시 업데이트
    final companionId = widget.companionId ?? detail?.companionId;
    if (companionId != null) {
      final chatRoomState = ref.watch(chatRoomNotifierProvider(companionId));
      chatRoomState.maybeWhen(
        loaded: (room, messages, isLoading) {
          final nicknames = <int, String>{};
          final profileImages = <int, String>{};
          for (final p in room.participants) {
            final id = int.tryParse(p.id);
            if (id != null) {
              nicknames[id] = p.nickname;
              if (p.profileImg.isNotEmpty) {
                profileImages[id] = p.profileImg;
              }
            }
          }
          if (nicknames.isNotEmpty) {
            Future.microtask(() {
              ref.read(dutchpayDetailNotifierProvider.notifier).updateNicknameCache(nicknames);
              ref.read(dutchpayDetailNotifierProvider.notifier).updateProfileImageCache(profileImages);
            });
          }
        },
        orElse: () {},
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: _buildAppBar(state),
      body: detail == null
          ? const Center(child: CircularProgressIndicator())
          : _buildBody(state, detail),
    );
  }

  PreferredSizeWidget _buildAppBar(DutchpayDetailState state) {
    final detail = state.detail;
    return CustomAppBar(
      leading: DutchpayBackButton(onPressed: _handleBack),
      titleWidget: () {
        if (state.isSettled && state.settledDate != null) {
          return Text(
            '결제완료 ${_formatDate(state.settledDate!)}',
            style: PretendardTextStyle.medium(
              fontSize: 13,
              color: const Color(0xFF7D7D7D),
            ),
          );
        }
        if (detail?.dutchpayStatus == DutchpayStatus.canceled && detail != null) {
          return Text(
            '환불완료 ${_formatDate(detail.createdAt)}',
            style: PretendardTextStyle.medium(
              fontSize: 13,
              color: const Color(0xFF7D7D7D),
            ),
          );
        }
        return null;
      }(),
      actions: [
        if (state.canCancel)
          TextButton(
            onPressed: _handleCancel,
            child: Text(
              '취소',
              style: PretendardTextStyle.medium(fontSize: 14, color: Colors.red),
            ),
          ),
      ],
    );
  }

  void _handleBack() {
    final detail = ref.read(dutchpayDetailNotifierProvider).detail;
    ref.read(dutchpayListNotifierProvider.notifier).loadDutchpays(
          refresh: true,
          companionId: detail?.companionId,
        );
    Navigator.of(context).pop();
  }

  Widget _buildBody(DutchpayDetailState state, DutchpayDetailEntity detail) {
    return Column(
      children: [
        DutchpayAmountHeader(
          amount: '${_formatAmount(detail.totalAmount)}원',
          dateLabel: '요청일 ${_formatDate(detail.createdAt)}',
          trailing: Image.asset('assets/images/ball_money.png', width: 160, height: 160),
        ),
        DutchpayMemberListCard(
          selectedTabIndex: state.selectedTabIndex,
          unsettledCount: state.unsettledCount,
          settledCount: state.settledCount,
          totalAmount: state.currentTabTotal,
          payments: state.currentPayments,
          splits: detail.splits,
          onTabChanged: (index) =>
              ref.read(dutchpayDetailNotifierProvider.notifier).changeTab(index),
          onRefresh: _handleRefresh,
          nicknameResolver: state.getNickname,
          profileImageUrlResolver: state.getProfileImageUrl,
          trailingBuilder: (payment, amount) => _buildTrailingWidget(state, payment, detail, amount),
        ),
      ],
    );
  }

  Future<void> _handleRefresh() async {
    if (widget.dutchpayId != null) {
      await ref.read(dutchpayDetailNotifierProvider.notifier).loadDetail(
            widget.dutchpayId!,
            companionId: widget.companionId,
          );
    }
  }

  Widget? _buildTrailingWidget(
    DutchpayDetailState state,
    DutchpayPaymentEntity payment,
    DutchpayDetailEntity detail,
    int amount,
  ) {
    if (!payment.paymentStatus.isUnsettled) return null;

    if (state.isCurrentUser(payment.userId)) {
      return DutchpayPayButton(onPressed: () => _handlePayment(detail.dutchpayId, amount));
    }
    return DutchpayNotifyButton(onPressed: () {});
  }

  Future<void> _handlePayment(int dutchpayId, int amount) async {
    final success = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => TossPaymentScreen(dutchpayId: dutchpayId, amount: amount),
      ),
    );
    if (success == true && mounted) {
      await ref.read(dutchpayDetailNotifierProvider.notifier).loadDetail(
            dutchpayId,
            companionId: widget.companionId,
          );
    }
  }

  Future<void> _handleCancel() async {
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
        await ref.read(dutchpayDetailNotifierProvider.notifier).loadDetail(
              widget.dutchpayId!,
              companionId: widget.companionId,
            );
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
      // 서버에서 UTC 시간을 타임존 정보 없이 보내므로 Z를 붙여서 UTC로 파싱
      final utcString = isoDate.endsWith('Z') ? isoDate : '${isoDate}Z';
      final dt = DateTime.parse(utcString).toLocal();
      const weekdays = ['월', '화', '수', '목', '금', '토', '일'];
      final wd = weekdays[dt.weekday - 1];
      return '${dt.year}.${dt.month.toString().padLeft(2, '0')}.${dt.day.toString().padLeft(2, '0')}($wd) ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
    } catch (_) {
      return isoDate;
    }
  }
}
