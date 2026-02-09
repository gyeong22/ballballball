import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../../../core/theme/app_color_styles.dart';
import '../../../../../../core/theme/app_fonts.dart';

/// 금액입력 화면에서 사용하는 금액 입력 필드
///
/// 밑줄 스타일의 텍스트 필드 + "원" 접미사로 구성.
/// [DutchpayMemberTile]의 trailing 슬롯에 넣어서 사용.
class DutchpayAmountInput extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final String hintText;
  final double width;

  const DutchpayAmountInput({
    super.key,
    this.controller,
    this.onChanged,
    this.hintText = '금액입력',
    this.width = 118,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              textAlign: TextAlign.right,
              style: KBODiaGothicTextStyle.medium(
                fontSize: 18,
                color: AppColorStyles.black,
              ),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: KBODiaGothicTextStyle.medium(
                  fontSize: 18,
                  color: const Color(0xFFA5A5A5),
                ),
                isDense: true,
                contentPadding: const EdgeInsets.only(bottom: 4),
                border: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF6F6C6C)),
                ),
                enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF6F6C6C)),
                ),
                focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: AppColorStyles.black, width: 1.5),
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '원',
            style: KBODiaGothicTextStyle.medium(
              fontSize: 20,
              color: const Color(0xFF151414),
            ),
          ),
        ],
      ),
    );
  }
}
