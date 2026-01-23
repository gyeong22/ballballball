import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import 'login_provider.dart';
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  Future<void> _handleLogin(Future<void> Function() action) async {
    await action();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorStyles.white,
      body: SafeArea(
        child: Center(
          child: SizedBox(
            width: 412,
            height: 917,
            child: Stack(
              children: [
                Positioned(
                  left: 94,
                  top: 190,
                  child: SizedBox(
                    width: 219,
                    height: 76,
                    child: Text(
                      '뽈뽈뽈',
                      textAlign: TextAlign.center,
                      style: KBODiaGothicTextStyle.bold(
                        fontSize: 40,
                        color: AppColorStyles.black,
                        height: 1.0,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 170,
                  top: 320,
                  child: Text(
                    '소셜로그인',
                    style: KBODiaGothicTextStyle.light(
                      fontSize: 14,
                      color: const Color(0xFFC7C7CC),
                      height: 1.5,
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: 380,
                  child: Center(
                    child: SizedBox(
                      width: 180,
                      height: 71,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () => _handleLogin(
                                  () => ref
                                  .read(loginNotifierProvider.notifier)
                                  .loginWithNaver(),
                            ),
                            child: const _SocialCircle(
                              backgroundColor: AppColorStyles.white,
                              borderColor: Color(0xFFF5F5F5),
                              child: Text(
                                'N',
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF03C75A),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          GestureDetector(
                            onTap: () => _handleLogin(
                                  () => ref
                                  .read(loginNotifierProvider.notifier)
                                  .loginWithKakao(),
                            ),
                            child: const _SocialCircle(
                              backgroundColor: AppColorStyles.white,
                              borderColor: Color(0xFFF7F7F7),
                              child: _KakaoBubbleIcon(size: 28),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialCircle extends StatelessWidget {
  final Color backgroundColor;
  final Color borderColor;
  final Widget child;

  const _SocialCircle({
    required this.backgroundColor,
    required this.borderColor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        border: Border.all(color: borderColor),
      ),
      alignment: Alignment.center,
      child: child,
    );
  }
}

class _KakaoBubbleIcon extends StatelessWidget {
  final double size;

  const _KakaoBubbleIcon({required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _KakaoBubblePainter(),
      ),
    );
  }
}

class _KakaoBubblePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bubblePaint = Paint()..color = AppColorStyles.black;
    final bubbleWidth = size.width * 0.92;
    final bubbleHeight = size.height * 0.78;
    final bubbleRect = Rect.fromCenter(
      center: Offset(size.width * 0.5, size.height * 0.45),
      width: bubbleWidth,
      height: bubbleHeight,
    );

    // Main oval bubble
    canvas.drawOval(bubbleRect, bubblePaint);

    // Tail (small triangle on lower-left)
    final tailPath = Path()
      ..moveTo(
        bubbleRect.left + bubbleWidth * 0.28,
        bubbleRect.bottom - bubbleHeight * 0.02,
      )
      ..lineTo(
        bubbleRect.left + bubbleWidth * 0.16,
        bubbleRect.bottom + bubbleHeight * 0.3,
      )
      ..lineTo(
        bubbleRect.left + bubbleWidth * 0.44,
        bubbleRect.bottom - bubbleHeight * 0.02,
      )
      ..close();
    canvas.drawPath(tailPath, bubblePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}