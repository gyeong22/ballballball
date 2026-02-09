import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../menu/presentation/menu/menu_provider.dart';
import '../../domain/entity/ticket_entity.dart';

class TicketDetailDialog extends ConsumerWidget {
  final TicketEntity ticket;

  const TicketDetailDialog({
    super.key,
    required this.ticket,
  });

  static Future<void> show(BuildContext context, TicketEntity ticket) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: const Color(0xE6000000),
      builder: (_) => TicketDetailDialog(ticket: ticket),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size;
    final nickname = ref.watch(userProfileProvider).whenOrNull(
              data: (user) => user.displayNickname,
            ) ??
        '';

    final maxWidth = (size.width * 0.88).clamp(300.0, 400.0);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: SizedBox(
        width: maxWidth,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 닫기 버튼
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(20),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    color: Colors.white70,
                    size: 20,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            // 티켓 본체
            _TicketBody(ticket: ticket, nickname: nickname),
          ],
        ),
      ),
    );
  }
}

/// 티켓 전체 본체
class _TicketBody extends StatelessWidget {
  final TicketEntity ticket;
  final String nickname;

  const _TicketBody({required this.ticket, required this.nickname});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // 상단: 그라디언트 헤더 (팀 매치업)
        _MatchHeader(ticket: ticket),
        // 중단: 정보 영역
        _InfoSection(ticket: ticket, nickname: nickname),
        // 절취선
        const _Perforation(),
        // 하단: 바코드
        _BarcodeSection(ticket: ticket),
      ],
    );
  }
}

/// 상단 그라디언트 매치업 헤더
class _MatchHeader extends StatelessWidget {
  final TicketEntity ticket;

  const _MatchHeader({required this.ticket});

  String _teamName(String? name) {
    final t = (name ?? '').trim();
    if (t.isEmpty) return '미정';
    return t.length > 5 ? '${t.substring(0, 5)}…' : t;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1B1B3A),
            Color(0xFF2D2B55),
            Color(0xFF3B2D6E),
          ],
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          // 날짜 칩
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(18),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withAlpha(30)),
            ),
            child: Text(
              '${ticket.formattedDate} (${ticket.dayOfWeek}) ${ticket.formattedTime}',
              style: PretendardTextStyle.medium(
                fontSize: 12,
                color: Colors.white70,
              ),
            ),
          ),
          const SizedBox(height: 20),
          // 팀 매치업
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Text(
                      'HOME',
                      style: PretendardTextStyle.medium(
                        fontSize: 10,
                        color: Colors.white38,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _teamName(ticket.homeTeam),
                      style: PretendardTextStyle.bold(
                        fontSize: 22,
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              // VS 뱃지
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF6C63FF),
                      Color(0xFF9D4EDD),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6C63FF).withAlpha(80),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    'VS',
                    style: PretendardTextStyle.bold(
                      fontSize: 11,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      'AWAY',
                      style: PretendardTextStyle.medium(
                        fontSize: 10,
                        color: Colors.white38,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _teamName(ticket.awayTeam),
                      style: PretendardTextStyle.bold(
                        fontSize: 22,
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// 중단 정보 섹션
class _InfoSection extends StatelessWidget {
  final TicketEntity ticket;
  final String nickname;

  const _InfoSection({required this.ticket, required this.nickname});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
      color: Colors.white,
      child: Column(
        children: [
          // 좌석 강조
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF6C63FF).withAlpha(14),
                  const Color(0xFF9D4EDD).withAlpha(10),
                ],
              ),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFF6C63FF).withAlpha(30),
              ),
            ),
            child: Column(
              children: [
                Text(
                  'SEAT',
                  style: PretendardTextStyle.medium(
                    fontSize: 10,
                    color: AppColorStyles.gray2,
                  ),
                ),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    ticket.seat.isEmpty ? '-' : ticket.seat,
                    style: PretendardTextStyle.bold(
                      fontSize: 18,
                      color: const Color(0xFF6C63FF),
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          // 정보 행들
          _InfoRow(
            icon: Icons.stadium_outlined,
            label: '구장',
            value: ticket.stadium ?? '-',
          ),
          const SizedBox(height: 12),
          if (nickname.isNotEmpty) ...[
            _InfoRow(
              icon: Icons.person_outline_rounded,
              label: '이름',
              value: nickname,
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

/// 정보 행 위젯
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColorStyles.gray2),
        const SizedBox(width: 8),
        Text(
          label,
          style: PretendardTextStyle.medium(
            fontSize: 13,
            color: AppColorStyles.gray2,
          ),
        ),
        const Spacer(),
        Flexible(
          child: Text(
            value,
            style: PretendardTextStyle.semiBold(
              fontSize: 14,
              color: AppColorStyles.black,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}

/// 절취선
class _Perforation extends StatelessWidget {
  const _Perforation();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 28,
      child: Stack(
        children: [
          // 흰 배경 연결
          Positioned.fill(
            child: Container(color: Colors.white),
          ),
          // 점선
          Align(
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: LayoutBuilder(
                builder: (context, c) {
                  final dashCount = (c.maxWidth / 8).floor();
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(dashCount, (_) {
                      return Container(
                        width: 4,
                        height: 1,
                        color: const Color(0xFFD0D0D0),
                      );
                    }),
                  );
                },
              ),
            ),
          ),
          // 왼쪽 반원
          Align(
            alignment: Alignment.centerLeft,
            child: Transform.translate(
              offset: const Offset(-12, 0),
              child: Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  color: Color(0xE6000000),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          // 오른쪽 반원
          Align(
            alignment: Alignment.centerRight,
            child: Transform.translate(
              offset: const Offset(12, 0),
              child: Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  color: Color(0xE6000000),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 하단 바코드 섹션
class _BarcodeSection extends StatelessWidget {
  final TicketEntity ticket;

  const _BarcodeSection({required this.ticket});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          _BarcodeBars(seed: ticket.verificationId),
          const SizedBox(height: 10),
          Text(
            ticket.verificationId.toUpperCase(),
            style: PretendardTextStyle.medium(
              fontSize: 11,
              color: AppColorStyles.gray3,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }
}

/// 바코드 바
class _BarcodeBars extends StatelessWidget {
  final String seed;
  const _BarcodeBars({required this.seed});

  @override
  Widget build(BuildContext context) {
    final hash = seed.codeUnits.fold<int>(0, (p, c) => p + c);

    return LayoutBuilder(
      builder: (context, c) {
        final available = c.maxWidth.clamp(0.0, 220.0);

        const gap = 1.4;
        const barH = 36.0;
        const thin = 1.0;
        const thick = 2.0;

        final approxPerBar = 1.4 + gap;
        final barCount = (available / approxPerBar).floor().clamp(22, 36);

        return Center(
          child: SizedBox(
            height: barH,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(barCount, (i) {
                final v = (hash + i * 11) % 10;
                final w = (v == 0 || v == 3 || v == 7) ? thick : thin;

                return Container(
                  width: w,
                  height: barH,
                  margin:
                      EdgeInsets.only(right: i == barCount - 1 ? 0 : gap),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2D2B55),
                    borderRadius: BorderRadius.circular(1),
                  ),
                );
              }),
            ),
          ),
        );
      },
    );
  }
}
