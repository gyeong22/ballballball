import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../shared/widgets/app_bar/custom_app_bar.dart';
import '../../domain/entity/dutchpay_summary_entity.dart';
import '../../widgets/dutchpay_back_button.dart';
import 'widgets/dutchpay_empty_state.dart';
import 'widgets/dutchpay_error_view.dart';
import 'widgets/dutchpay_fab.dart';
import 'widgets/dutchpay_settlement_card.dart';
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
  @override
  void initState() {
    super.initState();
    Future.microtask(_initializeList);
  }

  void _initializeList() {
    ref.read(dutchpayListNotifierProvider.notifier).loadDutchpays(companionId: widget.companionId);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(dutchpayListNotifierProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: _buildBody(state),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 50),
        child: DutchpayFab(onPressed: _navigateToCreate),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return CustomAppBar(
      leading: const DutchpayBackButton(),
      titleWidget: const Text(
        '더치페이',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColorStyles.textPrimary,
        ),
      ),
    );
  }

  Widget _buildBody(DutchpayListState state) {
    if (state.isLoading && state.dutchpays.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.errorMessage != null) {
      return DutchpayErrorView(message: state.errorMessage!, onRetry: _handleRefresh);
    }

    if (state.dutchpays.isEmpty) {
      return _buildEmptyState(state.isInitialized);
    }

    return _buildList(state.dutchpays);
  }

  Widget _buildEmptyState(bool isInitialized) {
    if (!isInitialized) return const SizedBox.shrink();

    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: const EdgeInsets.only(top: 87),
        child: DutchpayEmptyState(
          message: '아직 진행중인 더치페이가 없어요',
          onAddPressed: _navigateToCreate,
        ),
      ),
    );
  }

  Widget _buildList(List<DutchpaySummaryEntity> dutchpays) {
    return RefreshIndicator(
      onRefresh: () => ref
          .read(dutchpayListNotifierProvider.notifier)
          .loadDutchpays(refresh: true, companionId: widget.companionId),
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 80),
        itemCount: dutchpays.length,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _buildListItem(dutchpays[index]),
        ),
      ),
    );
  }

  Widget _buildListItem(DutchpaySummaryEntity item) {
    final statusLabel = item.dutchpayStatus.isProceeding ? null : item.dutchpayStatus.displayName;

    return DutchpaySettlementCard(
      amount: '${_formatAmount(item.totalAmount)}원',
      dateLabel: '요청일 ${_formatDate(item.createdAt)}',
      statusLabel: statusLabel,
      onTap: () => _navigateToDetail(item.dutchpayId),
    );
  }

  void _handleRefresh() {
    ref.read(dutchpayListNotifierProvider.notifier).loadDutchpays(
          refresh: true,
          companionId: widget.companionId,
        );
  }

  void _navigateToCreate() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => MemberSelectScreen(companionId: widget.companionId)),
    );
  }

  void _navigateToDetail(int dutchpayId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DutchpayDetailScreen(
          dutchpayId: dutchpayId,
          companionId: widget.companionId,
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

  String _formatDate(String isoDate) {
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
      return '${dt.year}.${dt.month.toString().padLeft(2, '0')}.${dt.day.toString().padLeft(2, '0')}($wd) ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
    } catch (_) {
      return isoDate;
    }
  }
}
