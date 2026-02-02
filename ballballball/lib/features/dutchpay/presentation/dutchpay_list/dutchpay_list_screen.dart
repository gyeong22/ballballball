import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../domain/entity/dutchpay_summary_entity.dart';
import '../../widgets/dutchpay_empty_state.dart';
import '../../widgets/dutchpay_settlement_card.dart';
import '../dutchpay_create/member/member_select_screen.dart';
import '../dutchpay_detail/dutchpay_detail_screen.dart';
import 'dutchpay_list_provider.dart';
import 'dutchpay_list_state.dart';

class DutchpayListScreen extends ConsumerStatefulWidget {
  final int companionId;

  const DutchpayListScreen({
    super.key,
    required this.companionId,
  });

  @override
  ConsumerState<DutchpayListScreen> createState() => _DutchpayListScreenState();
}

class _DutchpayListScreenState extends ConsumerState<DutchpayListScreen> {
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref
          .read(dutchpayListNotifierProvider.notifier)
          .loadDutchpays(companionId: widget.companionId);
      // 5초마다 자동 새로고침
      _startAutoRefresh();
    });
  }

  void _startAutoRefresh() {
    _refreshTimer?.cancel();
    _refreshTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      ref
          .read(dutchpayListNotifierProvider.notifier)
          .loadDutchpays(companionId: widget.companionId);
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(dutchpayListNotifierProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: AppColorStyles.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          '더치페이',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColorStyles.textPrimary,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColorStyles.white,
        elevation: 0,
      ),
      body: _buildBody(state),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 6, right: 6),
        child: SizedBox(
          width: 72,
          height: 72,
          child: FloatingActionButton(
            heroTag: 'dutchpay_fab',
            backgroundColor: AppColorStyles.primary20,
            elevation: 4,
            shape: const CircleBorder(),
            onPressed: _onCreateDutchpay,
            child: const Icon(
              Icons.add,
              color: AppColorStyles.primary100,
              size: 40,
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildBody(DutchpayListState state) {
    if (state.isLoading && state.dutchpays.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.errorMessage != null) {
      return _buildError(state.errorMessage!);
    }
    if (state.dutchpays.isEmpty) {
      return state.isInitialized
          ? Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 87),
                child: DutchpayEmptyState(
                  message: '아직 진행중인 더치페이가 없어요',
                  onAddPressed: _onCreateDutchpay,
                ),
              ),
            )
          : const SizedBox.shrink();
    }
    return _buildList(state.dutchpays);
  }

  Widget _buildList(List<DutchpaySummaryEntity> dutchpays) {
    return RefreshIndicator(
      onRefresh: () => ref
          .read(dutchpayListNotifierProvider.notifier)
          .loadDutchpays(refresh: true, companionId: widget.companionId),
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(top: 16, bottom: 100),
        itemCount: dutchpays.length,
        itemBuilder: (context, index) {
          final item = dutchpays[index];
          // 진행중이 아닌 경우에만 상태 표시
          final statusLabel = item.dutchpayStatus.isProceeding
              ? null
              : item.dutchpayStatus.displayName;
          return DutchpaySettlementCard(
            amount: '${_formatAmount(item.totalAmount)}원',
            dateLabel: '요청일 ${_formatDate(item.createdAt)}',
            statusLabel: statusLabel,
            onTap: () => _onDutchpayTap(item.dutchpayId),
          );
        },
      ),
    );
  }

  Widget _buildError(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Color(0xFF969696)),
          const SizedBox(height: 16),
          Text(
            message,
            style: KBODiaGothicTextStyle.medium(
              fontSize: 14,
              color: const Color(0xFF969696),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => ref
                .read(dutchpayListNotifierProvider.notifier)
                .loadDutchpays(refresh: true, companionId: widget.companionId),
            child: const Text('다시 시도'),
          ),
        ],
      ),
    );
  }

  void _onCreateDutchpay() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MemberSelectScreen(companionId: widget.companionId),
      ),
    );
  }

  void _onDutchpayTap(int dutchpayId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DutchpayDetailScreen(dutchpayId: dutchpayId),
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
