import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../shared/widgets/trimmed_asset_image.dart';

class PickSmallCard extends StatelessWidget {
  final String imageAsset;
  final String titleTop;
  final String titleBold;
  final String routeText;
  final String descText; // 사용 안 함
  final List<String> tags;
  final int matchPercent;
  final VoidCallback? onTap;

  const PickSmallCard({
    super.key,
    required this.imageAsset,
    required this.titleTop,
    required this.titleBold,
    required this.routeText,
    required this.descText,
    required this.tags,
    required this.matchPercent,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFEAF7FF),
              Color(0xFFF0ECFF),
              Color(0xFFFFF3E6),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFBFE6FF).withAlpha(60),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          // 오른쪽 여백 조금 줄이면 이미지/매칭률이 더 붙어 보입니다.
          padding: const EdgeInsets.fromLTRB(16, 16, 10, 16),
          child: Stack(
            children: [
              // 본문(Row)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 왼쪽 텍스트 영역
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // ✅ titleTop은 단독 (말줄임 덜 나옴)
                        Text(
                          titleTop,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: PretendardTextStyle.medium(
                            fontSize: 12,
                            color: const Color(0xFF3B3B6D),
                          ),
                        ),
                        const SizedBox(height: 6),

                        Text(
                          titleBold,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: PretendardTextStyle.bold(
                            fontSize: 18,
                            color: const Color(0xFF2B2B5E),
                          ),
                        ),
                        const SizedBox(height: 8),

                        Text(
                          routeText,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: PretendardTextStyle.semiBold(
                            fontSize: 13,
                            color: AppColorStyles.black,
                          ),
                        ),
                        const SizedBox(height: 8),

                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: tags.take(3).map((t) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withAlpha(160),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                '#$t',
                                style: PretendardTextStyle.medium(
                                  fontSize: 10,
                                  color: const Color(0xFF5B35FF),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),

                  // 간격 조금 줄이면 “오른쪽 더 붙는 느낌”
                  const SizedBox(width: 4),

                  // 오른쪽 이미지
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: SizedBox(
                      width: 90,
                      height: 90,
                      child: TrimmedAssetImage(
                        assetPath: imageAsset,
                        width: 90,
                        height: 90,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ],
              ),

            ],
          ),
        ),
      ),
    );
  }
}
