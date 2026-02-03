import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';

/// 더치페이 취소 확인 다이얼로그
class DutchpayCancelDialog extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  const DutchpayCancelDialog({
    super.key,
    required this.onCancel,
    required this.onConfirm,
  });

  static Future<bool?> show(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) => DutchpayCancelDialog(
        onCancel: () => Navigator.pop(context, false),
        onConfirm: () => Navigator.pop(context, true),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        '결제 취소',
        style: KBODiaGothicTextStyle.medium(
          fontSize: 18,
          color: AppColorStyles.black,
        ),
      ),
      content: Text(
        '더치페이를 취소하시겠습니까?\n이미 결제한 인원에게는 환불이 진행됩니다.',
        style: PretendardTextStyle.regular(
          fontSize: 14,
          color: AppColorStyles.black,
        ),
      ),
      actions: [
        TextButton(
          onPressed: onCancel,
          child: Text(
            '아니오',
            style: PretendardTextStyle.medium(
              fontSize: 14,
              color: AppColorStyles.gray2,
            ),
          ),
        ),
        TextButton(
          onPressed: onConfirm,
          child: Text(
            '취소하기',
            style: PretendardTextStyle.medium(
              fontSize: 14,
              color: Colors.red,
            ),
          ),
        ),
      ],
    );
  }
}

/// 환불 재시도 다이얼로그
class DutchpayRefundRetryDialog extends StatelessWidget {
  final int failedCount;
  final VoidCallback onLater;
  final VoidCallback onRetry;

  const DutchpayRefundRetryDialog({
    super.key,
    required this.failedCount,
    required this.onLater,
    required this.onRetry,
  });

  static Future<bool?> show(BuildContext context, {required int failedCount}) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => DutchpayRefundRetryDialog(
        failedCount: failedCount,
        onLater: () => Navigator.pop(context, false),
        onRetry: () => Navigator.pop(context, true),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        '환불 실패',
        style: KBODiaGothicTextStyle.medium(
          fontSize: 18,
          color: AppColorStyles.black,
        ),
      ),
      content: Text(
        '$failedCount건의 환불이 실패했습니다.\n재시도 하시겠습니까?',
        style: PretendardTextStyle.regular(
          fontSize: 14,
          color: AppColorStyles.black,
        ),
      ),
      actions: [
        TextButton(
          onPressed: onLater,
          child: Text(
            '나중에',
            style: PretendardTextStyle.medium(
              fontSize: 14,
              color: AppColorStyles.gray2,
            ),
          ),
        ),
        TextButton(
          onPressed: onRetry,
          child: Text(
            '재시도',
            style: PretendardTextStyle.medium(
              fontSize: 14,
              color: AppColorStyles.primary100,
            ),
          ),
        ),
      ],
    );
  }
}
