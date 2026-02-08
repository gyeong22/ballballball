import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../../../../shared/widgets/app_bar/custom_app_bar.dart';
import '../../../../dutchpay/widgets/dutchpay_back_button.dart';
import '../../../../dutchpay/widgets/dutchpay_bottom_button.dart';
import '../../../../dutchpay/widgets/dutchpay_member_tile.dart';
import 'star_rating_dialog.dart';

/// flutter run -t lib/features/menu/presentation/profile/evaluation/test_evaluation.dart
void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CompanionEvaluationTestScreen(),
    ),
  );
}

/// 동행 평가 화면 테스트용 (더미 데이터)
class CompanionEvaluationTestScreen extends StatefulWidget {
  const CompanionEvaluationTestScreen({super.key});

  @override
  State<CompanionEvaluationTestScreen> createState() =>
      _CompanionEvaluationTestScreenState();
}

class _CompanionEvaluationTestScreenState
    extends State<CompanionEvaluationTestScreen> {
  // 더미 멤버 데이터
  final List<_DummyMember> _members = [
    _DummyMember(userId: 1, nickname: '야구좋아요'),
    _DummyMember(userId: 2, nickname: '직관러'),
    _DummyMember(userId: 3, nickname: '삼성팬'),
  ];

  final Map<int, int> _ratings = {};

  bool get _isAllRated => _members.every((m) => _ratings.containsKey(m.userId));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: CustomAppBar(
        leading: const DutchpayBackButton(),
        titleWidget: Text(
          '동행 평가',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColorStyles.textPrimary,
          ),
        ),
      ),
      body: Column(
        children: [
          // 헤더 영역
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            color: const Color(0xFFF5F5F5),
            child: Text(
              '동행 평가를\n진행해주세요',
              style: KBODiaGothicTextStyle.medium(
                fontSize: 20,
                color: AppColorStyles.black,
              ),
            ),
          ),
          // 멤버 리스트 카드
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColorStyles.white,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
                boxShadow: [
                  BoxShadow(
                    color: AppColorStyles.black.withValues(alpha: 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // 평가 현황 뱃지
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColorStyles.primary100
                                .withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${_ratings.length}/${_members.length}명 평가 완료',
                            style: PretendardTextStyle.medium(
                              fontSize: 13,
                              color: AppColorStyles.primary100,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // 멤버 리스트
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: _members.length,
                      itemBuilder: (context, index) {
                        final member = _members[index];
                        final rating = _ratings[member.userId];

                        return DutchpayMemberTile(
                          nickname: member.nickname,
                          profileImageUrl: null,
                          onTap: () => _onMemberTap(member, rating),
                          trailing: rating != null
                              ? Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.star_rounded,
                                        size: 18, color: Color(0xFFFFD700)),
                                    const SizedBox(width: 2),
                                    Text(
                                      '$rating',
                                      style: PretendardTextStyle.bold(
                                        fontSize: 14,
                                        color: const Color(0xFFFFD700),
                                      ),
                                    ),
                                  ],
                                )
                              : Text(
                                  '평가하기',
                                  style: PretendardTextStyle.medium(
                                    fontSize: 14,
                                    color: AppColorStyles.primary100,
                                  ),
                                ),
                        );
                      },
                    ),
                  ),
                  // 하단 버튼
                  SafeArea(
                    top: false,
                    child: DutchpayBottomButton(
                      text: '평가 완료',
                      enabled: _isAllRated,
                      onPressed: () async {
                        await showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (_) => AlertDialog(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                            content: Text(
                              '동행평가가 완료되었습니다.',
                              textAlign: TextAlign.center,
                              style: PretendardTextStyle.medium(
                                fontSize: 16,
                                color: AppColorStyles.black,
                              ),
                            ),
                            actions: [
                              Center(
                                child: TextButton(
                                  onPressed: () =>
                                      Navigator.of(context).pop(),
                                  child: Text(
                                    '확인',
                                    style: PretendardTextStyle.medium(
                                      fontSize: 14,
                                      color: AppColorStyles.primary100,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _onMemberTap(_DummyMember member, int? currentRating) async {
    final rating = await StarRatingDialog.show(
      context,
      nickname: member.nickname,
      profileImageUrl: null,
      initialRating: currentRating,
    );

    if (rating != null) {
      setState(() {
        _ratings[member.userId] = rating;
      });
    }
  }
}

class _DummyMember {
  final int userId;
  final String nickname;

  _DummyMember({required this.userId, required this.nickname});
}
