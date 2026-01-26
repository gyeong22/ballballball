import 'package:flutter/material.dart';
import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../../domain/companion_list/companion_list_entity.dart';

/// 동행 카드 위젯
class CompanionCard extends StatelessWidget {
  final CompanionEntity companion;
  final VoidCallback? onTap;

  const CompanionCard({
    super.key,
    required this.companion,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 상단: 카테고리 배지 + 상태 배지
              Row(
                children: [
                  _buildCategoryBadge(),
                  const SizedBox(width: 8),
                  _buildStatusBadge(),
                  const Spacer(),
                  _buildTimeAgo(),
                ],
              ),

              const SizedBox(height: 12),

              // 제목
              Text(
                companion.title,
                style: PretendardTextStyle.bold(
                  fontSize: 16,
                  color: AppColorStyles.black,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: 8),

              // 내용 미리보기
              Text(
                companion.contentPreview,
                style: PretendardTextStyle.regular(
                  fontSize: 14,
                  color: AppColorStyles.gray1,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: 12),

              // 하단: 작성자 정보
              Row(
                children: [
                  const Icon(
                    Icons.person_outline,
                    size: 16,
                    color: AppColorStyles.gray2,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    companion.hostUserId,
                    style: PretendardTextStyle.regular(
                      fontSize: 13,
                      color: AppColorStyles.gray2,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Icon(
                    Icons.people_outline,
                    size: 16,
                    color: AppColorStyles.gray2,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '최대 ${companion.maxParticipants}명',
                    style: PretendardTextStyle.regular(
                      fontSize: 13,
                      color: AppColorStyles.gray2,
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

  /// 카테고리 배지
  Widget _buildCategoryBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColorStyles.primary20,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        companion.categoryDisplayName,
        style: PretendardTextStyle.semiBold(
          fontSize: 12,
          color: AppColorStyles.primary100,
        ),
      ),
    );
  }

  /// 상태 배지
  Widget _buildStatusBadge() {
    Color backgroundColor;
    Color textColor;

    if (companion.isOpen) {
      backgroundColor = AppColorStyles.primary100;
      textColor = AppColorStyles.white;
    } else if (companion.isFull) {
      backgroundColor = Colors.orange;
      textColor = AppColorStyles.white;
    } else {
      backgroundColor = AppColorStyles.gray2;
      textColor = AppColorStyles.white;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        companion.statusDisplayName,
        style: PretendardTextStyle.semiBold(
          fontSize: 12,
          color: textColor,
        ),
      ),
    );
  }

  /// 시간 표시
  Widget _buildTimeAgo() {
    return Text(
      companion.timeAgo,
      style: PretendardTextStyle.regular(
        fontSize: 12,
        color: AppColorStyles.gray2,
      ),
    );
  }
}