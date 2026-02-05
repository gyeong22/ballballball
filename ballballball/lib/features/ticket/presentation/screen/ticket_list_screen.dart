import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../domain/entity/ticket_entity.dart';
import '../provider/ticket_provider.dart';
import '../widgets/ticket_detail_dialog.dart';

/// 티켓 목록 화면
class TicketListScreen extends ConsumerWidget {
  const TicketListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(ticketListNotifierProvider);

    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        elevation: 0,
        title: Text(
          '나의 직관 기록',
          style: PretendardTextStyle.semiBold(
            fontSize: 18,
            color: AppColorStyles.black,
          ),
        ),
        centerTitle: true,
      ),
      body: state.when(
        initial: () => const Center(
          child: CircularProgressIndicator(color: AppColorStyles.primary100),
        ),
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColorStyles.primary100),
        ),
        loaded: (tickets) => _TicketListView(tickets: tickets),
        error: (message) => _ErrorView(
          message: message,
          onRetry: () {
            ref.read(ticketListNotifierProvider.notifier).refresh();
          },
        ),
        empty: () => const _EmptyView(),
      ),
    );
  }
}

/// 티켓 리스트 뷰
class _TicketListView extends StatelessWidget {
  final List<TicketEntity> tickets;

  const _TicketListView({required this.tickets});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        // RefreshIndicator는 ConsumerWidget 밖에 있으므로
        // ProviderScope.containerOf를 사용하거나 별도 처리 필요
      },
      color: AppColorStyles.primary100,
      child: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: tickets.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          return _TicketCard(ticket: tickets[index]);
        },
      ),
    );
  }
}

/// 티켓 카드
class _TicketCard extends StatelessWidget {
  final TicketEntity ticket;

  const _TicketCard({required this.ticket});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColorStyles.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // 상단 정보
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // 날짜 박스
                Container(
                  width: 56,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColorStyles.primary100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${ticket.gameAt.month}/${ticket.gameAt.day}',
                        style: PretendardTextStyle.bold(
                          fontSize: 14,
                          color: AppColorStyles.white,
                        ),
                      ),
                      Text(
                        ticket.dayOfWeek,
                        style: PretendardTextStyle.medium(
                          fontSize: 11,
                          color: AppColorStyles.white.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                // 경기 정보
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 팀 대결
                      Text(
                        ticket.matchInfo,
                        style: PretendardTextStyle.semiBold(
                          fontSize: 16,
                          color: AppColorStyles.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // 경기장
                      Row(
                        children: [
                          Icon(
                            Icons.stadium_outlined,
                            size: 14,
                            color: AppColorStyles.gray2,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              ticket.stadium,
                              style: PretendardTextStyle.regular(
                                fontSize: 12,
                                color: AppColorStyles.gray2,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      // 좌석
                      Row(
                        children: [
                          Icon(
                            Icons.event_seat_outlined,
                            size: 14,
                            color: AppColorStyles.gray2,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            ticket.seat,
                            style: PretendardTextStyle.regular(
                              fontSize: 12,
                              color: AppColorStyles.gray2,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // 구분선
          Container(
            height: 1,
            color: AppColorStyles.gray4,
          ),
          // 하단 버튼
          InkWell(
            onTap: () {
              TicketDetailDialog.show(context, ticket);
            },
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(16),
              bottomRight: Radius.circular(16),
            ),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.confirmation_number_outlined,
                    size: 18,
                    color: AppColorStyles.primary100,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '좌석 확인',
                    style: PretendardTextStyle.semiBold(
                      fontSize: 14,
                      color: AppColorStyles.primary100,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 빈 상태 뷰
class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.confirmation_number_outlined,
              size: 80,
              color: AppColorStyles.gray3,
            ),
            const SizedBox(height: 24),
            Text(
              '아직 직관 기록이 없어요',
              style: PretendardTextStyle.semiBold(
                fontSize: 18,
                color: AppColorStyles.black,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '경기장에서 티켓을 인증하고\n직관 기록을 남겨보세요!',
              style: PretendardTextStyle.regular(
                fontSize: 14,
                color: AppColorStyles.gray2,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// 에러 뷰
class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 60,
              color: AppColorStyles.gray2,
            ),
            const SizedBox(height: 16),
            Text(
              '티켓을 불러올 수 없습니다',
              style: PretendardTextStyle.semiBold(
                fontSize: 16,
                color: AppColorStyles.black,
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: onRetry,
              child: Text(
                '다시 시도',
                style: PretendardTextStyle.medium(
                  fontSize: 14,
                  color: AppColorStyles.primary100,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
