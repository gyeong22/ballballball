import 'dart:async';
import 'package:flutter/material.dart';

class TripleShuffleCarousel<T> extends StatefulWidget {
  final List<T> items;
  final Duration autoSlideInterval;

  /// 0.82~0.86 추천 (작을수록 옆 카드 많이 보임)
  final double viewportFraction;

  /// 중앙 카드 스케일
  final double centerScale;

  /// 옆 카드 스케일
  final double sideScale;

  /// 옆 카드 투명도
  final double sideOpacity;

  /// ✅ 덱 느낌: 옆 카드 y 오프셋 (px). 예: 10~18
  final double sideYOffset;

  final double height;

  /// 카드 빌더
  final Widget Function(BuildContext context, T item, bool isCenter) itemBuilder;

  /// 중앙 카드 탭
  final void Function(T item)? onCenterTap;

  const TripleShuffleCarousel({
    super.key,
    required this.items,
    required this.itemBuilder,
    this.onCenterTap,
    this.autoSlideInterval = const Duration(seconds: 3),
    this.viewportFraction = 0.84,
    this.centerScale = 1.04,
    this.sideScale = 0.92,
    this.sideOpacity = 0.78,
    this.sideYOffset = 14,
    this.height = 620,
  });

  @override
  State<TripleShuffleCarousel<T>> createState() => _TripleShuffleCarouselState<T>();
}

class _TripleShuffleCarouselState<T> extends State<TripleShuffleCarousel<T>> {
  late final PageController _controller;
  Timer? _timer;

  // 무한루프 느낌용 큰 시작점
  static const int _basePage = 100000;
  int _page = _basePage;

  @override
  void initState() {
    super.initState();
    _controller = PageController(
      viewportFraction: widget.viewportFraction,
      initialPage: _page,
    );
    _startAuto();
  }

  void _startAuto() {
    _timer?.cancel();
    if (widget.items.length <= 1) return;

    _timer = Timer.periodic(widget.autoSlideInterval, (_) {
      if (!mounted) return;
      _controller.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void didUpdateWidget(covariant TripleShuffleCarousel<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.items.length != widget.items.length) {
      _timer?.cancel();
      _page = _basePage;
      _controller.jumpToPage(_page);
      _startAuto();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  int _realIndex(int pageIndex) {
    final n = widget.items.length;
    if (n == 0) return 0;
    return pageIndex % n;
  }

  // ✅ 너무 멀리 이동하면(아주 많이 넘기면) 동일한 아이템 위치로 조용히 리센터링
  void _recenterIfNeeded() {
    if (!mounted || !_controller.hasClients) return;
    // page가 base에서 너무 멀어지면 리센터링
    const threshold = 2000;
    if ((_page - _basePage).abs() > threshold) {
      final n = widget.items.length;
      if (n == 0) return;

      final currentReal = _realIndex(_page);
      final target = _basePage - (_basePage % n) + currentReal;

      // 애니메이션 없이 점프 (사용자 눈에 안 튐)
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !_controller.hasClients) return;
        _controller.jumpToPage(target);
        setState(() => _page = target);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) return const SizedBox.shrink();

    return NotificationListener<ScrollNotification>(
      onNotification: (n) {
        // 사용자가 손으로 넘기는 중에는 자동 슬라이드 잠깐 멈춤
        if (n is ScrollStartNotification) _timer?.cancel();
        if (n is ScrollEndNotification) _startAuto();
        return false;
      },
      child: SizedBox(
        height: widget.height,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final page = _controller.hasClients && _controller.page != null
                ? _controller.page!
                : _page.toDouble();

            return PageView.builder(
              controller: _controller,
              onPageChanged: (p) {
                setState(() => _page = p);
                _recenterIfNeeded();
              },
              itemBuilder: (context, index) {
                final item = widget.items[_realIndex(index)];

                // 중앙에 가까울수록 dist=0, 옆으로 갈수록 dist=1
                final dist = (index - page).abs().clamp(0.0, 1.0);
                final isCenter = dist < 0.5;

                // 스케일/투명도 보간
                final scale = _lerp(widget.centerScale, widget.sideScale, dist);
                final opacity = _lerp(1.0, widget.sideOpacity, dist);

                // ✅ 덱 느낌: 옆 카드일수록 아래로 내려가게 (원하면 위로 올라가게도 가능)
                final yOffset = _lerp(0.0, widget.sideYOffset, dist);

                return Center(
                  child: Opacity(
                    opacity: opacity,
                    child: Transform.translate(
                      offset: Offset(0, yOffset),
                      child: Transform.scale(
                        scale: scale,
                        child: GestureDetector(
                          onTap: isCenter ? () => widget.onCenterTap?.call(item) : null,
                          behavior: HitTestBehavior.translucent,
                          child: widget.itemBuilder(context, item, isCenter),
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  double _lerp(double a, double b, double t) => a + (b - a) * t;
}
