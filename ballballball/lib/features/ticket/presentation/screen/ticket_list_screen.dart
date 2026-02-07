import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../menu/presentation/menu/menu_provider.dart';
import '../../../ocr/presentation/screen/ocr_screen.dart';
import '../../domain/entity/ticket_entity.dart';
import '../provider/ticket_provider.dart';
import '../widgets/ticket_detail_dialog.dart';

/// 티켓 목록 화면
class TicketListScreen extends ConsumerWidget {
  const TicketListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(ticketListNotifierProvider);
    final nickname = ref.watch(userProfileProvider).whenOrNull(
          data: (user) => user.displayNickname,
        ) ??
        '';

    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        elevation: 0,
        title: Text(
          '나의 직관 기록',
          style: PretendardTextStyle.bold(
            fontSize: 20,
            color: AppColorStyles.black,
          ),
        ),
        // centerTitle: true,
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
        empty: () => _EmptyView(nickname: nickname),
      ),
    );
  }
}

/// 티켓 리스트 뷰
class _TicketListView extends ConsumerWidget {
  final List<TicketEntity> tickets;

  const _TicketListView({required this.tickets});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nickname = ref.watch(userProfileProvider).whenOrNull(
          data: (user) => user.displayNickname,
        ) ??
        '';

    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(ticketListNotifierProvider.notifier).refresh();
      },
      color: AppColorStyles.primary100,
      child: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: tickets.length + 1, // +1 for banner
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: _ScanBanner(nickname: nickname),
            );
          }
          final ticketIndex = index - 1;
          return Padding(
            padding: EdgeInsets.only(
              bottom: ticketIndex < tickets.length - 1 ? 16 : 0,
            ),
            child: _TicketCard(ticket: tickets[ticketIndex]),
          );
        },
      ),
    );
  }
}

/// 스캔 배너
class _ScanBanner extends StatelessWidget {
  final String nickname;

  const _ScanBanner({required this.nickname});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const OcrScreen()),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFBFE6FF), Color(0xFFE9D9FF)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFBFE6FF).withAlpha(80),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nickname.isNotEmpty
                        ? '$nickname님'
                        : '',
                    style: PretendardTextStyle.semiBold(
                      fontSize: 15,
                      color: const Color(0xFF3B3B6D),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '오늘의 티켓을 저장해볼까요?',
                    style: PretendardTextStyle.bold(
                      fontSize: 17,
                      color: const Color(0xFF2B2B5E),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(180),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.qr_code_scanner_rounded,
                color: Color(0xFF5B35FF),
                size: 26,
              ),
            ),
          ],
        ),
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
                              ticket.stadium ?? '경기장 미정',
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
  final String nickname;

  const _EmptyView({required this.nickname});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _ScanBanner(nickname: nickname),
          const Spacer(),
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
          const Spacer(),
        ],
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
