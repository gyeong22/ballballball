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
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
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
              // 상단: 제목 + 상태 배지
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      companion.title,
                      style: PretendardTextStyle.bold(
                        fontSize: 16,
                        color: AppColorStyles.black,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _buildStatusBadge(),
                ],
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

              // 태그 (본문 아래)
              if (companion.tagNames.isNotEmpty) ...[
                const SizedBox(height: 8),
                _buildTags(),
              ],

              const SizedBox(height: 12),

              // 하단: 작성자 정보
              Row(
                children: [
                  // 프로필 이미지
                  CircleAvatar(
                    radius: 12,
                    backgroundImage: NetworkImage(companion.profileImg),
                    onBackgroundImageError: (_, __) {},
                    child: const Icon(Icons.person, size: 12),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    companion.nickname,
                    style: PretendardTextStyle.regular(
                      fontSize: 13,
                      color: AppColorStyles.gray2,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${companion.ageRange} ${companion.gender}',
                    style: PretendardTextStyle.regular(
                      fontSize: 12,
                      color: AppColorStyles.gray2,
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.people_outline,
                    size: 16,
                    color: AppColorStyles.gray2,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    companion.participantsDisplay,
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

  /// 태그 텍스트
  Widget _buildTags() {
    return Text(
      companion.tagNames.take(3).map((tag) => '#$tag').join(' '),
      style: PretendardTextStyle.regular(
        fontSize: 13,
        color: AppColorStyles.gray2,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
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
}