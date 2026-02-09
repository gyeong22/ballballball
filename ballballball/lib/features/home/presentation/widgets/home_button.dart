import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';

class HomeButton extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? imageAsset;
  final Color? backgroundColor;
  final Color? textColor;
  final VoidCallback? onTap;

  const HomeButton({
    super.key,
    required this.title,
    this.subtitle,
    this.imageAsset,
    this.backgroundColor,
    this.textColor,
    this.onTap,
  });

  factory HomeButton.aiChatbot({
    Key? key,
    VoidCallback? onTap,
  }) {
    return HomeButton(
      key: key,
      title: 'AI 챗봇',
      subtitle: '야구에 대해 물어보세요',
      imageAsset: 'assets/images/ballball_bet_front.png',
      backgroundColor: AppColorStyles.primary100,
      textColor: AppColorStyles.white,
      onTap: onTap,
    );
  }

  factory HomeButton.beginnerChat({
    Key? key,
    VoidCallback? onTap,
  }) {
    return HomeButton(
      key: key,
      title: '초보자 채팅',
      subtitle: '야구 초보자들과 대화해요',
      imageAsset: 'assets/images/ball.png',
      backgroundColor: Colors.white,
      textColor: AppColorStyles.black,
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bg = backgroundColor ?? AppColorStyles.primary80;
    final fg = textColor ?? AppColorStyles.white;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColorStyles.gray5.withValues(alpha: 0.3)),
          boxShadow: [
            BoxShadow(
              color: AppColorStyles.black.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      title,
                      maxLines: 1,
                      style: PretendardTextStyle.bold(
                        fontSize: 16,
                        color: fg,
                      ),
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        subtitle!,
                        maxLines: 1,
                        style: PretendardTextStyle.regular(
                          fontSize: 12,
                          color: fg.withValues(alpha: 0.8),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 5),
            _buildImage(fg),
          ],
        ),
      ),
    );
  }

  Widget _buildImage(Color fg) {
    if (imageAsset == null) {
      return _buildIconFallback(fg);
    }

    return SizedBox(
      width: 70,
      height: 70,
      child: Stack(
        clipBehavior: Clip.none, // 중요: 영역 밖으로 나가도 보이게
        children: [
          /// ✨ ball 뒤에 깔리는 반짝이 (왼쪽으로 이동)
          Positioned(
            left: -20,   // ← 값 키울수록 더 왼쪽
            top: -10,    // ↑ 값 줄이면 더 위
            child: Image.asset(
              'assets/images/sparkle.png',
              width: 90,
              height: 90,
              fit: BoxFit.contain,
              // color: fg.withValues(alpha: 0.25),
            ),
          ),

          /// ⚾ 앞에 오는 ball 이미지
          Align(
            alignment: Alignment.center,
            child: Image.asset(
              imageAsset!,
              width: 70,
              height: 70,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }



  Widget _buildIconFallback(Color fg) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: fg.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        Icons.image_not_supported_outlined,
        size: 28,
        color: fg,
      ),
    );
  }
}
