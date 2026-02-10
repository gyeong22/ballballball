import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../../../../shared/widgets/inputs/custom_text_field.dart';
import '../../../domain/profile_setup/baseball_level_entity.dart';
import '../../../domain/profile_setup/team_entity.dart';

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
      height: 56,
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
    this.errorText,
    this.successText,
    this.action,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final String? errorText;
  final String? successText;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '닉네임',
          style: KBODiaGothicTextStyle.medium(
            fontSize: 16,
            height: 1.4,
            color: const Color(0xFF121212),
          ),
        ),
        const SizedBox(height: 4),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                onChanged: onChanged,
                maxLength: 13,
                style: PretendardTextStyle.regular(
                  fontSize: 16,
                  color: AppColorStyles.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: '뽈뽈뽈 닉네임',
                  hintStyle: PretendardTextStyle.regular(
                    fontSize: 16,
                    color: AppColorStyles.textHint,
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                  filled: true,
                  fillColor: AppColorStyles.white,
                  counterText: '',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: AppColorStyles.gray3),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: AppColorStyles.gray3),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: AppColorStyles.gray3, width: 1.5),
                  ),
                ),
              ),
            ),
            if (action != null) ...[
              const SizedBox(width: 8),
              action!,
            ],
          ],
        ),
        if (errorText != null) ...[
          const SizedBox(height: 2),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              errorText!,
              style: KBODiaGothicTextStyle.light(
                fontSize: 12,
                height: 1.4,
                color: AppColorStyles.warning,
              ),
            ),
          ),
        ],
        if (successText != null) ...[
          const SizedBox(height: 2),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              successText!,
              style: KBODiaGothicTextStyle.light(
                fontSize: 12,
                height: 1.4,
                color: AppColorStyles.primary100,
              ),
            ),
          ),
        ],
      ],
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
    required this.teams,
    required this.onClose,
    required this.onSelect,
  });

  final List<TeamEntity> teams;
  final VoidCallback onClose;
  final ValueChanged<TeamEntity> onSelect;

  @override
  Widget build(BuildContext context) {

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
                      team.name,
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
    required this.levels,
    required this.onClose,
    required this.onSelect,
  });

  final List<BaseballLevelEntity> levels;
  final VoidCallback onClose;
  final ValueChanged<BaseballLevelEntity> onSelect;

  @override
  Widget build(BuildContext context) {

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
              itemCount: levels.length,
              itemBuilder: (context, index) {
                final level = levels[index];
                return InkWell(
                  onTap: () => onSelect(level),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      level.label,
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
