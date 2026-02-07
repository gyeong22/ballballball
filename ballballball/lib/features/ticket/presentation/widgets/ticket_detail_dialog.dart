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
      barrierColor: AppColorStyles.black.withValues(alpha: 0.75),
      builder: (_) => TicketDetailDialog(ticket: ticket),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size;
    final nickname = ref.watch(userProfileProvider).whenOrNull(
      data: (user) => user.displayNickname,
    ) ??
        '게스트';

    final maxWidth = (size.width * 0.88).clamp(300.0, 440.0);
    final maxHeight = (size.height * 0.80).clamp(520.0, 760.0);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
      child: SizedBox(
        width: maxWidth,
        height: maxHeight,
        child: Column(
          children: [
            _TopBar(
              title: '나의 티켓',
              onClose: () => Navigator.of(context).pop(),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _TicketShell(
                ticket: ticket,
                nickname: nickname,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final String title;
  final VoidCallback onClose;

  const _TopBar({
    required this.title,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox(width: 8),
        Expanded(
          child: Center(
            child: Text(
              title,
              style: PretendardTextStyle.semiBold(
                fontSize: 16,
                color: AppColorStyles.white,
              ),
            ),
          ),
        ),
        IconButton(
          onPressed: onClose,
          icon: const Icon(Icons.close, color: AppColorStyles.white),
        ),
      ],
    );
  }
}

/// 티켓 본체: 상단 카드 + 절취선 + 하단 카드
class _TicketShell extends StatelessWidget {
  final TicketEntity ticket;
  final String nickname;

  const _TicketShell({
    required this.ticket,
    required this.nickname,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Flexible(child: _TopTicketCard(ticket: ticket, nickname: nickname)),
        const _Perforation(),
        _BottomBarcodeCard(ticket: ticket),
      ],
    );
  }
}


class _TopTicketCard extends StatelessWidget {
  final TicketEntity ticket;
  final String nickname;

  const _TopTicketCard({
    required this.ticket,
    required this.nickname,
  });

  String _shortTeam(String? name) {
    final t = (name ?? '').trim();
    if (t.isEmpty) return '미정';
    // 너무 길면 4~6자 정도로 줄여서 티켓 느낌 유지
    return t.length > 6 ? '${t.substring(0, 6)}…' : t;
  }

  @override
  Widget build(BuildContext context) {
    final home = _shortTeam(ticket.homeTeam);
    final away = _shortTeam(ticket.awayTeam);

    return Container(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(26),
          topRight: Radius.circular(26),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColorStyles.black.withValues(alpha: 0.20),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 팀 VS 라인
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: AppColorStyles.gray5,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColorStyles.gray4),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _TeamBlock(
                    label: '홈',
                    team: home,
                    align: CrossAxisAlignment.start,
                  ),
                ),
                const SizedBox(width: 10),
                _VsBadge(),
                const SizedBox(width: 10),
                Expanded(
                  child: _TeamBlock(
                    label: '원정',
                    team: away,
                    align: CrossAxisAlignment.end,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // 정보 그리드
          _KeyValueGrid(
            left: [
              _KV('이름', nickname),
              _KV('날짜', ticket.formattedDate),
              _KV('구장', ticket.stadium ?? '-'),
            ],
            right: [
              _KV('시간', ticket.formattedTime),
              _KV('요일', ticket.dayOfWeek),
            ],
          ),

          const SizedBox(height: 12),

          // 좌석 태그 중앙 강조
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _SeatPill(value: ticket.seat),
            ],
          ),
        ],
      ),
    );
  }
}

class _BottomBarcodeCard extends StatelessWidget {
  final TicketEntity ticket;
  const _BottomBarcodeCard({required this.ticket});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(26),
          bottomRight: Radius.circular(26),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColorStyles.black.withValues(alpha: 0.20),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          _BarcodeBars(seed: ticket.verificationId),
          const SizedBox(height: 10),
          Text(
            ticket.verificationId.toUpperCase(),
            style: PretendardTextStyle.medium(
              fontSize: 11,
              color: AppColorStyles.gray2,
            ),
          ),
        ],
      ),
    );
  }
}

/// 절취선
class _Perforation extends StatelessWidget {
  const _Perforation();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24,
      child: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: LayoutBuilder(
                builder: (context, c) {
                  final count = (c.maxWidth / 10).floor().clamp(12, 60);
                  return Row(
                    children: List.generate(count, (i) {
                      final isDash = i.isEven;
                      return Expanded(
                        child: Container(
                          height: 1,
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          color: isDash ? AppColorStyles.gray4 : Colors.transparent,
                        ),
                      );
                    }),
                  );
                },
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: AppColorStyles.black.withValues(alpha: 0.75),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: AppColorStyles.black.withValues(alpha: 0.75),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ===== 작은 컴포넌트들 =====

class _Chip extends StatelessWidget {
  final String text;
  const _Chip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColorStyles.gray5,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColorStyles.gray4),
      ),
      child: Text(
        text,
        style: PretendardTextStyle.semiBold(
          fontSize: 11,
          color: AppColorStyles.gray2,
        ),
      ),
    );
  }
}

class _TeamBlock extends StatelessWidget {
  final String label;
  final String team;
  final CrossAxisAlignment align;

  const _TeamBlock({
    required this.label,
    required this.team,
    required this.align,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: align,
      children: [
        Text(
          label,
          style: PretendardTextStyle.medium(
            fontSize: 12,
            color: AppColorStyles.gray2,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          team,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: PretendardTextStyle.bold(
            fontSize: 20,
            color: AppColorStyles.black,
          ),
        ),
      ],
    );
  }
}

class _VsBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        shape: BoxShape.circle,
        border: Border.all(color: AppColorStyles.gray4),
        boxShadow: [
          BoxShadow(
            color: AppColorStyles.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Text(
          'VS',
          style: PretendardTextStyle.bold(
            fontSize: 12,
            color: AppColorStyles.black,
          ),
        ),
      ),
    );
  }
}

class _SeatPill extends StatelessWidget {
  final String value;
  const _SeatPill({required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 320), // ✅ 너무 넓게 퍼지는 것 방지(선택)
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColorStyles.primary100.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColorStyles.primary100.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.event_seat_outlined, size: 16, color: AppColorStyles.primary100),
          const SizedBox(width: 8),
          Text(
            '좌석 ',
            style: PretendardTextStyle.medium(
              fontSize: 12,
              color: AppColorStyles.gray2,
            ),
          ),

          // ✅ 여기서부터: 좌석이 길면 "가로 스크롤"로 전체 확인 가능
          Flexible(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Text(
                value.trim().isEmpty ? '-' : value.trim(),
                style: PretendardTextStyle.bold(
                  fontSize: 14,
                  color: AppColorStyles.primary100,
                ),
                softWrap: false,
                overflow: TextOverflow.visible, // ✅ 자르지 않음
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Key/Value grid (2열)
class _KeyValueGrid extends StatelessWidget {
  final List<_KV> left;
  final List<_KV> right;

  const _KeyValueGrid({
    required this.left,
    required this.right,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _KVColumn(items: left, alignEnd: false)),
        const SizedBox(width: 18),
        Expanded(child: _KVColumn(items: right, alignEnd: true)),
      ],
    );
  }
}

class _KVColumn extends StatelessWidget {
  final List<_KV> items;
  final bool alignEnd;

  const _KVColumn({
    required this.items,
    required this.alignEnd,
  });

  String _ellipsize(String s, {int max = 14}) {
    final t = s.trim();
    if (t.length <= max) return t;
    return '${t.substring(0, max - 1)}…';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: items.map((e) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Column(
            crossAxisAlignment: alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              Text(
                e.k,
                style: PretendardTextStyle.regular(
                  fontSize: 11,
                  color: AppColorStyles.gray2,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                _ellipsize(e.v, max: 16),
                style: PretendardTextStyle.semiBold(
                  fontSize: 14,
                  color: AppColorStyles.black,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _KV {
  final String k;
  final String v;
  const _KV(this.k, this.v);
}

/// ✅ 얇고 깔끔한 “티켓용” 바코드 (너무 뚱뚱해지지 않음)
class _BarcodeBars extends StatelessWidget {
  final String seed;
  const _BarcodeBars({required this.seed});

  @override
  Widget build(BuildContext context) {
    final hash = seed.codeUnits.fold<int>(0, (p, c) => p + c);

    return LayoutBuilder(
      builder: (context, c) {
        final available = c.maxWidth.clamp(0.0, 240.0);

        const gap = 1.4;
        const barH = 34.0;

        // ✅ 폭 고정(얇게) + 개수만 조절
        const thin = 1.0;
        const thick = 2.0;

        final approxPerBar = (1.4 + gap);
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
                  margin: EdgeInsets.only(right: i == barCount - 1 ? 0 : gap),
                  decoration: BoxDecoration(
                    color: AppColorStyles.black,
                    borderRadius: BorderRadius.circular(1.2),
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
