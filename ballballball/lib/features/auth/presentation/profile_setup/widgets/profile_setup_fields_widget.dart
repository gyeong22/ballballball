import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../../../../shared/widgets/inputs/custom_text_field.dart';

class ProfileSetupNicknameCheckButton extends StatelessWidget {
  const ProfileSetupNicknameCheckButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 74,
      height: 40,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFF0096E9),
          side: const BorderSide(color: Color(0xFF0096E9)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
          padding: EdgeInsets.zero,
        ),
        child: Text(
          label,
          style: KBODiaGothicTextStyle.medium(
            fontSize: 16,
            height: 1.2,
            color: const Color(0xFF0096E9),
          ),
        ),
      ),
    );
  }
}

class ProfileSetupNicknameField extends StatelessWidget {
  const ProfileSetupNicknameField({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return ProfileSetupInputFieldShell(
      label: '닉네임',
      child: CustomTextField(
        controller: controller,
        onChanged: onChanged,
        hint: '뽈뽈뽈 닉네임',
        contentPadding: const EdgeInsets.symmetric(horizontal: 14),
        borderRadius: 10,
      ),
    );
  }
}

class ProfileSetupSelectField extends StatefulWidget {
  const ProfileSetupSelectField({
    super.key,
    required this.label,
    required this.placeholder,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String placeholder;
  final String? value;
  final VoidCallback onTap;

  @override
  State<ProfileSetupSelectField> createState() =>
      _ProfileSetupSelectFieldState();
}

class _ProfileSetupSelectFieldState extends State<ProfileSetupSelectField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value ?? '');
  }

  @override
  void didUpdateWidget(covariant ProfileSetupSelectField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _controller.text = widget.value ?? '';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProfileSetupInputFieldShell(
      label: widget.label,
      child: CustomTextField(
        controller: _controller,
        readOnly: true,
        onTap: widget.onTap,
        hint: widget.placeholder,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14),
        borderRadius: 10,
        suffixIcon: Transform.rotate(
          angle: -math.pi / 2,
          child: Icon(
            Icons.chevron_left,
            size: 24,
            color: AppColorStyles.textPrimary,
          ),
        ),
      ),
    );
  }
}

class ProfileSetupInputFieldShell extends StatelessWidget {
  const ProfileSetupInputFieldShell({
    super.key,
    required this.label,
    required this.child,
  });

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: KBODiaGothicTextStyle.medium(
            fontSize: 16,
            height: 1.4,
            color: const Color(0xFF121212),
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 55,
          child: child,
        ),
      ],
    );
  }
}

class ProfileSetupTeamSelectSheet extends StatelessWidget {
  const ProfileSetupTeamSelectSheet({
    super.key,
    required this.onClose,
    required this.onSelect,
  });

  final VoidCallback onClose;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final teams = [
      '기아 타이거즈',
      '삼성 라이온즈',
      '한화 이글스',
      '엘지 트윈스',
      '두산 베어스',
      'SSG 랜더스',
      'NC 다이노스',
      'KT 위즈',
      '키움 히어로즈',
      '롯데 자이언츠',
      '응원하고 있는 팀이 없어요',
    ];

    return SizedBox(
      height: 554,
      child: Column(
        children: [
          const SizedBox(height: 16),
          Row(
            children: [
              const SizedBox(width: 24),
              Expanded(
                child: Text(
                  '응원팀 선택',
                  textAlign: TextAlign.center,
                  style: KBODiaGothicTextStyle.medium(
                    fontSize: 20,
                    height: 1.5,
                    color: AppColorStyles.textPrimary,
                  ),
                ),
              ),
              SizedBox(
                width: 48,
                child: IconButton(
                  onPressed: onClose,
                  icon: const Icon(
                    Icons.close,
                    color: AppColorStyles.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              itemCount: teams.length,
              itemBuilder: (context, index) {
                final team = teams[index];
                return InkWell(
                  onTap: () => onSelect(team),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Text(
                      team,
                      style: PretendardTextStyle.regular(
                        fontSize: 20,
                        height: 1.5,
                        color: AppColorStyles.textPrimary,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileSetupSkillSelectSheet extends StatelessWidget {
  const ProfileSetupSkillSelectSheet({
    super.key,
    required this.onClose,
    required this.onSelect,
  });

  final VoidCallback onClose;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final skills = [
      '뉴비 입니다.',
      '고인물 입니다.'
    ];

    return SizedBox(
      height: 306,
      child: Column(
        children: [
          const SizedBox(height: 16),
          Row(
            children: [
              const SizedBox(width: 24),
              Expanded(
                child: Text(
                  '야구 덕력 선택',
                  textAlign: TextAlign.center,
                  style: KBODiaGothicTextStyle.medium(
                    fontSize: 20,
                    height: 1.5,
                    color: AppColorStyles.textPrimary,
                  ),
                ),
              ),
              SizedBox(
                width: 48,
                child: IconButton(
                  onPressed: onClose,
                  icon: const Icon(
                    Icons.close,
                    color: AppColorStyles.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(30, 12, 30, 0),
              itemCount: skills.length,
              itemBuilder: (context, index) {
                final skill = skills[index];
                return InkWell(
                  onTap: () => onSelect(skill),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      skill,
                      style: PretendardTextStyle.regular(
                        fontSize: 20,
                        height: 1.5,
                        color: AppColorStyles.textPrimary,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
