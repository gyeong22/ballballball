import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../core/auth/auth_provider.dart';
import '../../../../main.dart';
import '../../../onboarding/presentation/screen/onboarding_intro_screen.dart';
import '../../domain/profile_setup/baseball_level_entity.dart';
import '../../domain/profile_setup/team_entity.dart';
import 'profile_setup_provider.dart';
import 'widgets/profile_setup_fields_widget.dart';

class ProfileSetupScreen extends ConsumerStatefulWidget {
  final bool isNewUser;

  const ProfileSetupScreen({
    super.key,
    this.isNewUser = true,
  });

  @override
  ConsumerState<ProfileSetupScreen> createState() =>
      _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  final TextEditingController _nicknameController = TextEditingController();

  @override
  void dispose() {
    _nicknameController.dispose();
    super.dispose();
  }

  void _openTeamSheet(List<TeamEntity> teams) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColorStyles.backgroundPrimary,
      barrierColor: AppColorStyles.withOpacity(AppColorStyles.gray2, 0.7),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) {
        return ProfileSetupTeamSelectSheet(
          teams: teams,
          onClose: () => Navigator.of(context).pop(),
          onSelect: (value) {
            ref.read(profileSetupNotifierProvider.notifier).setFavoriteTeam(
              value,
            );
            Navigator.of(context).pop();
          },
        );
      },
    );
  }

  void _openSkillSheet(List<BaseballLevelEntity> levels) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColorStyles.backgroundPrimary,
      barrierColor: AppColorStyles.withOpacity(AppColorStyles.gray2, 0.7),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) {
        return ProfileSetupSkillSelectSheet(
          levels: levels,
          onClose: () => Navigator.of(context).pop(),
          onSelect: (value) {
            ref.read(profileSetupNotifierProvider.notifier).setBaseballLevel(
              value,
            );
            Navigator.of(context).pop();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(profileSetupNotifierProvider);
    final viewModel = ref.read(profileSetupNotifierProvider.notifier);
    final teamsAsync = ref.watch(profileSetupTeamsProvider);
    final levelsAsync = ref.watch(profileSetupLevelsProvider);
    final teams = teamsAsync.valueOrNull ?? const <TeamEntity>[];
    final levels = levelsAsync.valueOrNull ?? const <BaseballLevelEntity>[];
    final canOpenTeams = teamsAsync.hasValue;
    final canOpenLevels = levelsAsync.hasValue;
    const nicknameErrors = {
      '이미 사용중인 닉네임입니다.',
      '닉네임 중복 확인을 해주세요.',
      '닉네임을 입력해주세요.',
      '닉네임은 2~12자로 입력해주세요.',
      '닉네임은 2-12자로 입력해 주세요.',
      '닉네임 확인에 실패했습니다.',
    };
    final nicknameError = nicknameErrors.contains(state.errorMessage)
        ? state.errorMessage
        : null;
    final nicknameSuccess = (state.isNicknameChecked && state.errorMessage == null && state.nickname.trim().isNotEmpty)
        ? '사용 가능한 닉네임입니다.'
        : null;
    final formError = state.errorMessage == '필수 항목을 모두 선택해주세요.' ? state.errorMessage : null;
    final canProceed = state.nickname.trim().isNotEmpty &&
        state.isNicknameChecked &&
        state.favoriteTeam != null &&
        state.baseballLevel != null &&
        !state.isLoading;
    final theme = Theme.of(context);
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: AppColorStyles.gray3),
    );

    return Theme(
      data: theme.copyWith(
        textSelectionTheme: theme.textSelectionTheme.copyWith(
          cursorColor: AppColorStyles.gray3,
          selectionColor: AppColorStyles.withOpacity(AppColorStyles.gray3, 0.3),
          selectionHandleColor: AppColorStyles.gray3,
        ),
        inputDecorationTheme: theme.inputDecorationTheme.copyWith(
          border: inputBorder,
          enabledBorder: inputBorder,
          focusedBorder: inputBorder.copyWith(
            borderSide: const BorderSide(color: AppColorStyles.gray3, width: 1.5),
          ),
        ),
      ),
      child: Scaffold(
        backgroundColor: AppColorStyles.backgroundPrimary,
        body: SafeArea(
          top: false,
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () => FocusScope.of(context).unfocus(),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 41),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 90),
                    Text(
                      '프로필을 설정해볼까요',
                      style: KBODiaGothicTextStyle.medium(
                        fontSize: 20,
                        height: 1.5,
                        color: AppColorStyles.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '사용하실 닉네임과 정보를 알려주세요!\n입력해주신 정보는 좀 더 정확한 매칭 시스템을 제공해드리는데 사용됩니다.',
                      style: KBODiaGothicTextStyle.light(
                        fontSize: 14,
                        height: 1.5,
                        color: AppColorStyles.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 46),
                    ProfileSetupNicknameField(
                      controller: _nicknameController,
                      onChanged: viewModel.setNickname,
                      errorText: nicknameError,
                      successText: nicknameSuccess,
                      action: ProfileSetupNicknameCheckButton(
                        label: '확인',
                        onPressed: state.isLoading
                            ? null
                            : () => viewModel.checkNickname(),
                      ),
                    ),
                    const SizedBox(height: 26),
                    ProfileSetupSelectField(
                      label: '응원하는 팀',
                      placeholder: '응원하는 팀을 선택해주세요',
                      value: state.favoriteTeam?.name,
                      onTap: canOpenTeams ? () => _openTeamSheet(teams) : () {},
                    ),
                    const SizedBox(height: 26),
                    ProfileSetupSelectField(
                      label: '야구 덕력',
                      placeholder: '당신의 덕력은?',
                      value: state.baseballLevel?.label,
                      onTap: canOpenLevels ? () => _openSkillSheet(levels) : () {},
                    ),
                    if (formError != null) ...[
                      const SizedBox(height: 5),
                      Text(
                        formError,
                        textAlign: TextAlign.left,
                        style: KBODiaGothicTextStyle.light(
                          fontSize: 12,
                          height: 1.4,
                          color: AppColorStyles.warning,
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                    PrimaryButton(
                      text: '다음',
                      onPressed: () async {
                        final saved = await viewModel.saveProfile();
                        if (!mounted || !saved) {
                          return;
                        }
                        // 신규 사용자인 경우 온보딩 인트로 화면으로 이동
                        if (widget.isNewUser) {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (_) => OnboardingIntroScreen(
                                onSkip: () async {
                                  await ref.read(authNotifierProvider.notifier).markSignupCompleted();
                                  if (!context.mounted) return;
                                  Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(builder: (_) => const MyApp()),
                                    (route) => false,
                                  );
                                },
                                onSkipLater: () async {
                                  await ref.read(authNotifierProvider.notifier).markSignupCompleted();
                                  if (!context.mounted) return;
                                  Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(builder: (_) => const MyApp()),
                                    (route) => false,
                                  );
                                },
                              ),
                            ),
                            (route) => false,
                          );
                        } else {
                          await ref.read(authNotifierProvider.notifier).markSignupCompleted();
                          if (!mounted) return;
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(builder: (_) => const MyApp()),
                            (route) => false,
                          );
                        }
                      },
                      isFullWidth: true,
                      height: 60,
                      borderRadius: 10,
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
