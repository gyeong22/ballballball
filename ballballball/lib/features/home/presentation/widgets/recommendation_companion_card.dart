import 'dart:async';

import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../domain/entity/recommended_companion_entity.dart';

export '../../domain/entity/recommended_companion_entity.dart';

/// 추천 동행 카드 위젯 (홈 화면용)
/// 매칭률은 카드에서는 표시하지 않고 상세보기에서 사용
class RecommendationCompanionCard extends StatelessWidget {
  final RecommendedCompanionEntity companion;
  final VoidCallback? onTap;

  const RecommendationCompanionCard({
    super.key,
    required this.companion,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        width: 240,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColorStyles.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColorStyles.black.withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 제목
            Text(
              companion.title,
              style: PretendardTextStyle.semiBold(
                fontSize: 16,
                color: AppColorStyles.black,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 12),

            /// 인원 표시
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              child: Row(
                children: [
                  Icon(
                    Icons.person,
                    size:12,

                  ),
                  Text(
                    companion.participantsDisplay,
                    style: PretendardTextStyle.medium(
                      fontSize: 12,
                      color: AppColorStyles.primary100,
                    ),
                  ),
                ],

              )
            ),

            const SizedBox(height: 12),

            /// 태그
            if (companion.tagNames.isNotEmpty)
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: companion.tagNames.take(3).map((tag) {
                  return Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColorStyles.primary100.withAlpha(77),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '#$tag',
                      style: PretendardTextStyle.medium(
                        fontSize: 11,
                        color: Colors.black,
             
                      ),
                    ),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }
}

/// 추천 동행 가로 스크롤 리스트

class RecommendationCompanionList extends StatefulWidget {
  final String? title;
  final List<RecommendedCompanionEntity> companions;
  final Function(RecommendedCompanionEntity companion)? onItemTap;
  final VoidCallback? onViewAllTap;

  /// 자동 넘김 간격 (기본 3초)
  final Duration autoSlideInterval;

  const RecommendationCompanionList({
    super.key,
    this.title,
    required this.companions,
    this.onItemTap,
    this.onViewAllTap,
    this.autoSlideInterval = const Duration(seconds: 3),
  });

  @override
  State<RecommendationCompanionList> createState() =>
      _RecommendationCompanionListState();
}

class _RecommendationCompanionListState
    extends State<RecommendationCompanionList> {
  late final PageController _controller;
  Timer? _timer;
  int _index = 0;

  @override
  void initState() {
    super.initState();

    // 옆이 안 보이게: viewportFraction = 1.0
    _controller = PageController(viewportFraction: 1.0);

    _startAutoSlide();
  }

  void _startAutoSlide() {
    _timer?.cancel();

    if (widget.companions.length <= 1) return;

    _timer = Timer.periodic(widget.autoSlideInterval, (_) {
      if (!mounted) return;

      final next = (_index + 1) % widget.companions.length;
      _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void didUpdateWidget(covariant RecommendationCompanionList oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 데이터가 바뀌면 자동 슬라이드 재시작
    if (oldWidget.companions.length != widget.companions.length) {
      _index = 0;
      _controller.jumpToPage(0);
      _startAutoSlide();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.title!,
                  style: KBODiaGothicTextStyle.bold(
                    fontSize: 18,
                    color: AppColorStyles.black,
                  ),
                ),
                if (widget.onViewAllTap != null)
                  GestureDetector(
                    onTap: widget.onViewAllTap,
                    child: Text(
                      '전체보기',
                      style: PretendardTextStyle.medium(
                        fontSize: 14,
                        color: AppColorStyles.gray2,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 12),

        SizedBox(
          height: 130,
          child: PageView.builder(
            controller: _controller,
            itemCount: widget.companions.length,
            onPageChanged: (i) => _index = i,
            // 한 페이지가 화면을 꽉 채우게 + 좌우 padding 유지
            itemBuilder: (context, index) {
              final item = widget.companions[index];

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: RecommendationCompanionCard(
                  companion: item,
                  onTap: () => widget.onItemTap?.call(item),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
