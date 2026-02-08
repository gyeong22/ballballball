import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';

/// 별점 평가 다이얼로그
///
/// 유저 아바타 + 닉네임 + 별 5개를 표시하며,
/// 별을 탭하면 해당 점수까지 선택됩니다.
/// 확인 시 선택된 별점을 반환합니다.
class StarRatingDialog extends StatefulWidget {
  final String nickname;
  final String? profileImageUrl;
  final int? initialRating;

  const StarRatingDialog({
    super.key,
    required this.nickname,
    this.profileImageUrl,
    this.initialRating,
  });

  /// 다이얼로그를 표시하고 선택된 별점(1~5)을 반환. 취소 시 null.
  static Future<int?> show(
    BuildContext context, {
    required String nickname,
    String? profileImageUrl,
    int? initialRating,
  }) {
    return showDialog<int>(
      context: context,
      builder: (_) => StarRatingDialog(
        nickname: nickname,
        profileImageUrl: profileImageUrl,
        initialRating: initialRating,
      ),
    );
  }

  @override
  State<StarRatingDialog> createState() => _StarRatingDialogState();
}

class _StarRatingDialogState extends State<StarRatingDialog> {
  int _selectedRating = 0;

  @override
  void initState() {
    super.initState();
    _selectedRating = widget.initialRating ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColorStyles.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 유저 아바타
            _buildAvatar(),
            const SizedBox(height: 12),
            // 닉네임
            Text(
              widget.nickname,
              style: PretendardTextStyle.bold(
                fontSize: 18,
                color: AppColorStyles.black,
              ),
            ),
            const SizedBox(height: 20),
            // 별점
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                final starIndex = index + 1;
                return GestureDetector(
                  onTap: () => setState(() => _selectedRating = starIndex),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Icon(
                      starIndex <= _selectedRating
                          ? Icons.star_rounded
                          : Icons.star_border_rounded,
                      size: 40,
                      color: starIndex <= _selectedRating
                          ? const Color(0xFFFFD700)
                          : AppColorStyles.gray3,
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),
            // 버튼
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      foregroundColor: AppColorStyles.primary100,
                      elevation: 0,
                      side: const BorderSide(
                        color: AppColorStyles.primary100,
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text(
                      '취소',
                      style: PretendardTextStyle.medium(
                        fontSize: 15,
                        color: AppColorStyles.primary100,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _selectedRating > 0
                        ? () => Navigator.of(context).pop(_selectedRating)
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColorStyles.primary100,
                      disabledBackgroundColor: AppColorStyles.gray4,
                      foregroundColor: AppColorStyles.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text(
                      '확인',
                      style: PretendardTextStyle.medium(
                        fontSize: 15,
                        color: _selectedRating > 0
                            ? AppColorStyles.white
                            : AppColorStyles.gray3,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    if (widget.profileImageUrl != null && widget.profileImageUrl!.isNotEmpty) {
      return CircleAvatar(
        radius: 30,
        backgroundImage: NetworkImage(widget.profileImageUrl!),
        backgroundColor: AppColorStyles.gray4,
      );
    }
    return CircleAvatar(
      radius: 30,
      backgroundColor: AppColorStyles.gray4,
      child: const Icon(
        Icons.person,
        size: 32,
        color: AppColorStyles.gray2,
      ),
    );
  }
}
