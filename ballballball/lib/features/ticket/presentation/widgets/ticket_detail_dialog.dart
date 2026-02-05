import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../domain/entity/ticket_entity.dart';

/// 세로 티켓 모양 상세 다이얼로그
class TicketDetailDialog extends StatelessWidget {
  final TicketEntity ticket;

  const TicketDetailDialog({
    super.key,
    required this.ticket,
  });

  /// 다이얼로그 표시
  static Future<void> show(BuildContext context, TicketEntity ticket) {
    return showDialog(
      context: context,
      barrierColor: AppColorStyles.black.withValues(alpha: 0.7),
      builder: (context) => TicketDetailDialog(ticket: ticket),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
      child: _TicketCard(ticket: ticket),
    );
  }
}

/// 세로 티켓 카드
class _TicketCard extends StatelessWidget {
  final TicketEntity ticket;

  const _TicketCard({required this.ticket});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColorStyles.black.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 상단 헤더 (팀 로고 영역)
          _buildHeader(),
          // 점선 구분선
          _buildDashedDivider(),
          // 경기 정보
          _buildMatchInfo(),
          // 점선 구분선
          _buildDashedDivider(),
          // 좌석 정보
          _buildSeatInfo(),
          // 점선 구분선
          _buildDashedDivider(),
          // 하단 바코드 영역
          _buildBarcode(),
        ],
      ),
    );
  }

  /// 상단 헤더
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColorStyles.primary100,
            AppColorStyles.primary80,
          ],
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          // 티켓 타이틀
          Text(
            'BASEBALL TICKET',
            style: PretendardTextStyle.bold(
              fontSize: 12,
              color: AppColorStyles.white.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 16),
          // 팀 대결 정보
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 홈팀
              _TeamBadge(
                teamName: ticket.homeTeam ?? '미정',
                label: 'HOME',
              ),
              const SizedBox(width: 16),
              // VS
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColorStyles.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    'VS',
                    style: PretendardTextStyle.bold(
                      fontSize: 12,
                      color: AppColorStyles.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // 어웨이팀
              _TeamBadge(
                teamName: ticket.awayTeam ?? '미정',
                label: 'AWAY',
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 경기 정보
  Widget _buildMatchInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
      child: Column(
        children: [
          // 날짜
          _InfoRow(
            icon: Icons.calendar_today_outlined,
            label: '경기 날짜',
            value: '${ticket.formattedDate} (${ticket.dayOfWeek})',
          ),
          const SizedBox(height: 12),
          // 시간
          _InfoRow(
            icon: Icons.access_time_outlined,
            label: '경기 시간',
            value: ticket.formattedTime,
          ),
          const SizedBox(height: 12),
          // 경기장
          _InfoRow(
            icon: Icons.stadium_outlined,
            label: '경기장',
            value: ticket.stadium ?? '경기장 미정',
          ),
        ],
      ),
    );
  }

  /// 좌석 정보
  Widget _buildSeatInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
      child: Column(
        children: [
          Text(
            'SEAT',
            style: PretendardTextStyle.medium(
              fontSize: 12,
              color: AppColorStyles.gray2,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            decoration: BoxDecoration(
              color: AppColorStyles.gray5,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColorStyles.primary100.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Center(
              child: Text(
                ticket.seat,
                style: PretendardTextStyle.bold(
                  fontSize: 24,
                  color: AppColorStyles.primary100,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 바코드 영역
  Widget _buildBarcode() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
      decoration: const BoxDecoration(
        color: AppColorStyles.gray5,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          // 바코드 시뮬레이션
          Container(
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(30, (index) {
                final width = (index % 3 == 0) ? 3.0 : (index % 2 == 0) ? 2.0 : 1.0;
                return Container(
                  width: width,
                  height: 50,
                  margin: const EdgeInsets.symmetric(horizontal: 1),
                  color: AppColorStyles.black,
                );
              }),
            ),
          ),
          const SizedBox(height: 8),
          // 티켓 ID
          Text(
            ticket.verificationId.substring(0, 8).toUpperCase(),
            style: PretendardTextStyle.medium(
              fontSize: 10,
              color: AppColorStyles.gray2,
            ),
          ),
        ],
      ),
    );
  }

  /// 점선 구분선
  Widget _buildDashedDivider() {
    return Stack(
      children: [
        // 점선
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: List.generate(30, (index) {
              return Expanded(
                child: Container(
                  height: 1,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  color: index % 2 == 0 ? AppColorStyles.gray4 : Colors.transparent,
                ),
              );
            }),
          ),
        ),
        // 왼쪽 반원
        Positioned(
          left: -12,
          top: -12,
          child: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: AppColorStyles.black.withValues(alpha: 0.7),
              shape: BoxShape.circle,
            ),
          ),
        ),
        // 오른쪽 반원
        Positioned(
          right: -12,
          top: -12,
          child: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: AppColorStyles.black.withValues(alpha: 0.7),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}

/// 팀 배지
class _TeamBadge extends StatelessWidget {
  final String teamName;
  final String label;

  const _TeamBadge({
    required this.teamName,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: AppColorStyles.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColorStyles.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Text(
              teamName.length > 2 ? teamName.substring(0, 2) : teamName,
              style: PretendardTextStyle.bold(
                fontSize: 16,
                color: AppColorStyles.primary100,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: PretendardTextStyle.medium(
            fontSize: 10,
            color: AppColorStyles.white.withValues(alpha: 0.8),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          teamName,
          style: PretendardTextStyle.semiBold(
            fontSize: 14,
            color: AppColorStyles.white,
          ),
        ),
      ],
    );
  }
}

/// 정보 행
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
        Icon(
          icon,
          size: 20,
          color: AppColorStyles.gray2,
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: PretendardTextStyle.regular(
                fontSize: 11,
                color: AppColorStyles.gray2,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: PretendardTextStyle.semiBold(
                fontSize: 14,
                color: AppColorStyles.black,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
