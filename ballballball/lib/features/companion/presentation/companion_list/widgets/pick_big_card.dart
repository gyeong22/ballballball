import 'package:flutter/material.dart';

class PickBigCard extends StatelessWidget {
  final String imageAsset;
  final String titleTop;
  final String titleBold;
  final String routeText;
  final String descText;
  final List<String> tags;
  final int matchPercent;
  final VoidCallback? onViewDetail;
  final VoidCallback? onViewOthers;

  const PickBigCard({
    super.key,
    required this.imageAsset,
    required this.titleTop,
    required this.titleBold,
    required this.routeText,
    required this.descText,
    required this.tags,
    required this.matchPercent,
    this.onViewDetail,
    this.onViewOthers,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFEAF7FF),
              Color(0xFFF0ECFF),
              Color(0xFFFFF3E6),
            ],
          ),
        ),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
            Text(titleTop,
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(titleBold,
                style: const TextStyle(
                    fontSize: 24, fontWeight: FontWeight.w900)),

            const SizedBox(height: 12),

            SizedBox(
              height: 130,
              child: Transform.translate(
                offset: const Offset(12, 0), // 👉 오른쪽으로 정확히
                child: Image.asset(
                  imageAsset,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(height: 10),
            Text(routeText,
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text(
              descText,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),

            Wrap(
              alignment: WrapAlignment.center,
              spacing: 10,
              runSpacing: 4,
              children: tags.take(3).map((t) {
                return Text(
                  '# $t',
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w600),
                );
              }).toList(),
            ),

            const SizedBox(height: 12),
            const Text('매칭률',
                style: TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(
              '$matchPercent%',
              style: const TextStyle(
                  fontSize: 40, fontWeight: FontWeight.w900),
            ),

            const SizedBox(height: 8),

            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: SizedBox(
                height: 8,
                child: LinearProgressIndicator(
                  value: (matchPercent.clamp(0, 100)) / 100.0,
                  backgroundColor: Colors.white.withValues(alpha: 0.65),
                  valueColor:
                      const AlwaysStoppedAnimation(Color(0xFFFF9D2E)),
                ),
              ),
            ),

            const SizedBox(height: 14),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: onViewDetail,
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: const Color(0xFFD8CCFF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  '지금 보러가기',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF5B35FF),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),
            GestureDetector(
              onTap: onViewOthers,
              child: const Text(
                '다른 동행 보러가기',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF6B5B00),
                ),
              ),
            ),
            ],
          ),
        ),
      ),
    );
  }
}
