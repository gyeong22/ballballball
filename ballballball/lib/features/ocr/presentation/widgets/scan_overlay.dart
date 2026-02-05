import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';

/// 스캔 영역 오버레이 위젯
class ScanOverlay extends StatelessWidget {
  const ScanOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _ScanOverlayPainter(),
      child: const SizedBox.expand(),
    );
  }
}

/// 스캔 영역 오버레이 페인터
class _ScanOverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withValues(alpha: 0.5)
      ..style = PaintingStyle.fill;

    // 세로로 긴 티켓 프레임 (가로:세로 = 약 2:3 비율)
    final frameWidth = size.width * 0.75;
    final frameHeight = frameWidth * 1.5;

    final scanRect = Rect.fromCenter(
      center: Offset(size.width / 2, size.height / 2 - 30),
      width: frameWidth,
      height: frameHeight,
    );

    // 반투명 오버레이 (스캔 영역 제외)
    final path = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
      ..addRRect(RRect.fromRectAndRadius(scanRect, const Radius.circular(12)))
      ..fillType = PathFillType.evenOdd;
    canvas.drawPath(path, paint);

    // 스캔 영역 테두리
    final borderPaint = Paint()
      ..color = AppColorStyles.primary100
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawRRect(
      RRect.fromRectAndRadius(scanRect, const Radius.circular(12)),
      borderPaint,
    );

    // 코너 강조
    _drawCorners(canvas, scanRect);
  }

  void _drawCorners(Canvas canvas, Rect rect) {
    final cornerPaint = Paint()
      ..color = AppColorStyles.primary100
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    const cornerLength = 30.0;
    const radius = 12.0;

    // 좌상단
    canvas.drawLine(
      Offset(rect.left, rect.top + cornerLength),
      Offset(rect.left, rect.top + radius),
      cornerPaint,
    );
    canvas.drawLine(
      Offset(rect.left + cornerLength, rect.top),
      Offset(rect.left + radius, rect.top),
      cornerPaint,
    );

    // 우상단
    canvas.drawLine(
      Offset(rect.right, rect.top + cornerLength),
      Offset(rect.right, rect.top + radius),
      cornerPaint,
    );
    canvas.drawLine(
      Offset(rect.right - cornerLength, rect.top),
      Offset(rect.right - radius, rect.top),
      cornerPaint,
    );

    // 좌하단
    canvas.drawLine(
      Offset(rect.left, rect.bottom - cornerLength),
      Offset(rect.left, rect.bottom - radius),
      cornerPaint,
    );
    canvas.drawLine(
      Offset(rect.left + cornerLength, rect.bottom),
      Offset(rect.left + radius, rect.bottom),
      cornerPaint,
    );

    // 우하단
    canvas.drawLine(
      Offset(rect.right, rect.bottom - cornerLength),
      Offset(rect.right, rect.bottom - radius),
      cornerPaint,
    );
    canvas.drawLine(
      Offset(rect.right - cornerLength, rect.bottom),
      Offset(rect.right - radius, rect.bottom),
      cornerPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
