import 'package:flutter/material.dart';
import 'dutchpay_member_tile.dart';
import 'dutchpay_amount_input.dart';
import 'dutchpay_bottom_button.dart';
import 'dutchpay_amount_header.dart';
import 'dutchpay_status_tab.dart';
import 'dutchpay_payment_tile.dart';
import 'dutchpay_empty_state.dart';
import 'dutchpay_settlement_card.dart';
import '../../../core/theme/app_color_styles.dart';
import '../../../core/theme/app_fonts.dart';

/// 더치페이 위젯 테스트 화면
///
/// main.dart의 home을 DutchpayWidgetsTestScreen()으로 바꿔서 실행.
class DutchpayWidgetsTestScreen extends StatefulWidget {
  const DutchpayWidgetsTestScreen({super.key});

  @override
  State<DutchpayWidgetsTestScreen> createState() =>
      _DutchpayWidgetsTestScreenState();
}

class _DutchpayWidgetsTestScreenState extends State<DutchpayWidgetsTestScreen> {
  int _selectedTab = 0;
  final _amountController1 = TextEditingController();
  final _amountController2 = TextEditingController();
  final _amountController3 = TextEditingController();

  @override
  void dispose() {
    _amountController1.dispose();
    _amountController2.dispose();
    _amountController3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: AppBar(
        title: Text(
          '더치페이 위젯 테스트',
          style: KBODiaGothicTextStyle.medium(fontSize: 15),
        ),
        centerTitle: true,
        backgroundColor: AppColorStyles.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('1. DutchpayEmptyState'),
            Container(
              height: 200,
              color: AppColorStyles.white,
              child: DutchpayEmptyState(
                message: '아직 진행중인 정산이 없어요',
                onAddPressed: () => _showSnackBar('+ 버튼 클릭'),
              ),
            ),

            const Divider(height: 32),
            _buildSectionTitle('2. DutchpaySettlementCard'),
            DutchpaySettlementCard(
              amount: '58000원',
              dateLabel: '요청일 2026.01.27(화) 14:33',
              onTap: () => _showSnackBar('카드 클릭'),
            ),
            DutchpaySettlementCard(
              amount: '23000원',
              dateLabel: '요청일 2026.01.28(수) 10:00',
              onTap: () => _showSnackBar('카드 클릭'),
            ),

            const Divider(height: 32),
            _buildSectionTitle('3. DutchpayMemberTile + MemberRemoveButton'),
            DutchpayMemberTile(
              nickname: '야구러버',
              trailing: MemberRemoveButton(
                onPressed: () => _showSnackBar('야구러버 제거'),
              ),
            ),
            DutchpayMemberTile(
              nickname: '집중력박살',
              trailing: MemberRemoveButton(
                onPressed: () => _showSnackBar('집중력박살 제거'),
              ),
            ),
            DutchpayMemberTile(
              nickname: '만다린',
              trailing: MemberRemoveButton(
                onPressed: () => _showSnackBar('만다린 제거'),
              ),
            ),

            const Divider(height: 32),
            _buildSectionTitle('4. DutchpayMemberTile + DutchpayAmountInput'),
            DutchpayMemberTile(
              nickname: '야구러버',
              trailing: DutchpayAmountInput(controller: _amountController1),
            ),
            DutchpayMemberTile(
              nickname: '집중력박살',
              trailing: DutchpayAmountInput(controller: _amountController2),
            ),
            DutchpayMemberTile(
              nickname: '만다린',
              trailing: DutchpayAmountInput(controller: _amountController3),
            ),

            const Divider(height: 32),
            _buildSectionTitle('5. DutchpayAmountHeader'),
            DutchpayAmountHeader(
              amount: '58000원',
              dateLabel: '요청일 2026.01.27(화) 14:33',
            ),
            const SizedBox(height: 8),
            DutchpayAmountHeader(
              amount: '58000원',
              dateLabel: '요청일 2026.01.27(화) 14:33',
              trailing: const Icon(
                Icons.chevron_right,
                color: Color(0xFF151414),
              ),
            ),

            const Divider(height: 32),
            _buildSectionTitle('6. DutchpayStatusTab'),
            Container(
              color: AppColorStyles.white,
              child: DutchpayStatusTab(
                selectedIndex: _selectedTab,
                tabs: const [
                  DutchpayTabItem(label: '미정산', count: 1),
                  DutchpayTabItem(label: '정산완료', count: 2),
                ],
                onTabChanged: (index) {
                  setState(() => _selectedTab = index);
                },
              ),
            ),
            Container(
              color: AppColorStyles.white,
              padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 8),
              child: Text(
                '총 35,000원',
                style: KBODiaGothicTextStyle.medium(
                  fontSize: 13,
                  color: const Color(0xFF969696),
                ),
              ),
            ),

            const Divider(height: 32),
            _buildSectionTitle('7. DutchpayPaymentTile'),
            Container(
              color: AppColorStyles.white,
              child: const Column(
                children: [
                  DutchpayPaymentTile(
                    nickname: '추쪽이',
                    amount: '10,000원',
                  ),
                  DutchpayPaymentTile(
                    nickname: '야구러버',
                    amount: '10,000원',
                    dateLabel: '26.01.27(화) 14:33',
                  ),
                  DutchpayPaymentTile(
                    nickname: '야구바보',
                    amount: '15,000원',
                    dateLabel: '26.01.27(화) 14:33',
                  ),
                ],
              ),
            ),

            const Divider(height: 32),
            _buildSectionTitle('8. DutchpayBottomButton'),
            DutchpayBottomButton(
              text: '정산하기',
              onPressed: () => _showSnackBar('정산하기 클릭'),
            ),
            DutchpayBottomButton(
              text: '비활성 상태',
              enabled: false,
              onPressed: () {},
            ),
            DutchpayBottomButton(
              text: '로딩 중...',
              isLoading: true,
              onPressed: () {},
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Text(
        title,
        style: PretendardTextStyle.bold(
          fontSize: 14,
          color: AppColorStyles.primary100,
        ),
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ));
  }
}
