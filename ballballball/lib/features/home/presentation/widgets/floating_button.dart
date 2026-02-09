import 'package:flutter/material.dart';

class GradientIconFab extends StatelessWidget {
  final VoidCallback? onPressed;
  final double size;
  final Widget icon;
  final List<Color> colors;
  final String? tooltip;

  const GradientIconFab({
    super.key,
    this.onPressed,
    this.size = 64,
    required this.icon,
    this.colors = const [
      Color(0xFFBFE6FF),
      Color(0xFFE9D9FF),
    ],
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        // 그림자를 Container에 주면 사각형 잔상이 생기지 않습니다.
        boxShadow: const [
          BoxShadow(
            blurRadius: 12,
            offset: Offset(0, 6),
            color: Color(0x22000000),
          ),
        ],
        gradient: LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: colors,
        ),
      ),
      child: Material(
        color: Colors.transparent, // 그라데이션이 보여야 하므로 투명하게
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(), // 클릭 피드백(물결)을 원형으로 제한
          child: Center(child: icon),
        ),
      ),
    );
  }
}