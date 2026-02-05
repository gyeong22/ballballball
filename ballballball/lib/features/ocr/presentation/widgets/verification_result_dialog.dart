import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../data/dto/ticket_verification_dto.dart';

/// 티켓 검증 결과 다이얼로그
class VerificationResultDialog extends StatelessWidget {
  final TicketVerificationResultDto result;
  final VoidCallback onConfirm;
  final VoidCallback onRetry;

  const VerificationResultDialog({
    super.key,
    required this.result,
    required this.onConfirm,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildIcon(),
            const SizedBox(height: 20),
            _buildTitle(),
            const SizedBox(height: 12),
            _buildMessage(),
            const SizedBox(height: 24),
            _buildButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildIcon() {
    IconData icon;
    Color color;

    if (result.isApproved) {
      icon = Icons.check_circle;
      color = AppColorStyles.success;
    } else if (result.isRejected) {
      icon = Icons.cancel;
      color = AppColorStyles.warning;
    } else {
      icon = Icons.info;
      color = AppColorStyles.secondaryOrange100;
    }

    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 48, color: color),
    );
  }

  Widget _buildTitle() {
    String title;

    if (result.isApproved) {
      title = '인증 완료';
    } else if (result.isRejected) {
      title = '인증 실패';
    } else if (result.needsReview) {
      title = '검토 필요';
    } else {
      title = '처리 중';
    }

    return Text(
      title,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: AppColorStyles.black,
      ),
    );
  }

  Widget _buildMessage() {
    String message;

    if (result.isApproved) {
      message = '티켓이 성공적으로 인증되었습니다.';
    } else if (result.isRejected) {
      message = _getRejectMessage();
    } else if (result.needsReview) {
      message = '티켓 정보를 확인 중입니다.\n잠시 후 다시 확인해주세요.';
    } else {
      message = '티켓 검증을 처리하고 있습니다.';
    }

    return Text(
      message,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 16,
        height: 1.5,
        color: AppColorStyles.gray1,
      ),
    );
  }

  String _getRejectMessage() {
    switch (result.reasonCode) {
      case 'INVALID_DATE':
        return '유효하지 않은 날짜입니다.\n티켓 날짜를 확인해주세요.';
      case 'INVALID_SEAT':
        return '좌석 정보를 확인할 수 없습니다.';
      case 'DUPLICATE':
        return '이미 인증된 티켓입니다.';
      case 'EXPIRED':
        return '만료된 티켓입니다.';
      default:
        return '티켓 인증에 실패했습니다.\n다시 시도해주세요.';
    }
  }

  Widget _buildButtons() {
    if (result.isApproved) {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onConfirm,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColorStyles.primary100,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text(
            '확인',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColorStyles.white,
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: onConfirm,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: const BorderSide(color: AppColorStyles.gray3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              '닫기',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColorStyles.gray1,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: onRetry,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColorStyles.primary100,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              '다시 시도',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColorStyles.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
