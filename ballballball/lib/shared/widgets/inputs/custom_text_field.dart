import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_color_styles.dart';
import '../../../core/theme/app_fonts.dart';
import 'package:flutter/widget_previews.dart';

/// 앱 전체에서 사용하는 커스텀 TextField
///
/// 사용 예시:
/// ```dart
/// CustomTextField(
///   label: '제목',
///   hint: '제목을 입력하세요',
///   controller: _titleController,
///   onChanged: (value) => print(value),
/// )
/// ```
class CustomTextField extends StatelessWidget {
  final String? label;
  final String? hint;
  final String? errorText;
  final String? helperText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final ValueChanged<String>? onSubmitted;
  final bool readOnly;
  final bool obscureText;
  final bool enabled;
  final bool autofocus;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final List<TextInputFormatter>? inputFormatters;
  final FocusNode? focusNode;
  final TextCapitalization textCapitalization;
  final EdgeInsetsGeometry? contentPadding;
  final double borderRadius;

  const CustomTextField({
    super.key,
    this.label,
    this.hint,
    this.errorText,
    this.helperText,
    this.controller,
    this.onChanged,
    this.onTap,
    this.onSubmitted,
    this.readOnly = false,
    this.obscureText = false,
    this.enabled = true,
    this.autofocus = false,
    this.keyboardType,
    this.textInputAction,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.suffixIcon,
    this.prefixIcon,
    this.inputFormatters,
    this.focusNode,
    this.textCapitalization = TextCapitalization.none,
    this.contentPadding,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null && errorText!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: KBODiaGothicTextStyle.bold(
              fontSize: 14,
              color: AppColorStyles.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
        ],
        TextField(
          controller: controller,
          onChanged: onChanged,
          onTap: onTap,
          onSubmitted: onSubmitted,
          readOnly: readOnly,
          obscureText: obscureText,
          enabled: enabled,
          autofocus: autofocus,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          maxLines: maxLines,
          minLines: minLines,
          maxLength: maxLength,
          inputFormatters: inputFormatters,
          focusNode: focusNode,
          textCapitalization: textCapitalization,
          style: PretendardTextStyle.regular(
            fontSize: 16,
            color: enabled ? AppColorStyles.textPrimary : AppColorStyles.textDisabled,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: PretendardTextStyle.regular(
              fontSize: 16,
              color: AppColorStyles.textHint,
            ),
            helperText: helperText,
            helperStyle: PretendardTextStyle.regular(
              fontSize: 12,
              color: AppColorStyles.textHint,
            ),
            errorText: null, // 별도로 표시
            suffixIcon: suffixIcon,
            prefixIcon: prefixIcon,
            contentPadding: contentPadding ??
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            filled: true,
            fillColor: enabled ? AppColorStyles.white : AppColorStyles.gray4,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(color: AppColorStyles.gray3),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(
                color: hasError ? AppColorStyles.warning : AppColorStyles.gray3,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(
                color: hasError ? AppColorStyles.warning : AppColorStyles.primary100,
                width: 1.5,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(color: AppColorStyles.gray4),
            ),
            counterText: '',
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(
                Icons.error_outline,
                size: 14,
                color: AppColorStyles.warning,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  errorText!,
                  style: PretendardTextStyle.regular(
                    fontSize: 12,
                    color: AppColorStyles.warning,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// 비밀번호 입력용 TextField (토글 버튼 포함)
class PasswordTextField extends StatefulWidget {
  final String? label;
  final String? hint;
  final String? errorText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final bool enabled;

  const PasswordTextField({
    super.key,
    this.label,
    this.hint = '비밀번호를 입력하세요',
    this.errorText,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.textInputAction,
    this.focusNode,
    this.enabled = true,
  });

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool _isObscured = true;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      label: widget.label,
      hint: widget.hint,
      errorText: widget.errorText,
      controller: widget.controller,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      textInputAction: widget.textInputAction,
      focusNode: widget.focusNode,
      enabled: widget.enabled,
      obscureText: _isObscured,
      keyboardType: TextInputType.visiblePassword,
      suffixIcon: IconButton(
        icon: Icon(
          _isObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          color: AppColorStyles.gray2,
          size: 22,
        ),
        onPressed: () {
          setState(() {
            _isObscured = !_isObscured;
          });
        },
      ),
    );
  }
}

/// 여러 줄 입력용 TextArea
class TextArea extends StatelessWidget {
  final String? label;
  final String? hint;
  final String? errorText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final int maxLines;
  final int minLines;
  final int? maxLength;
  final bool enabled;
  final bool showCounter;

  const TextArea({
    super.key,
    this.label,
    this.hint,
    this.errorText,
    this.controller,
    this.onChanged,
    this.maxLines = 5,
    this.minLines = 3,
    this.maxLength,
    this.enabled = true,
    this.showCounter = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label!,
                style: KBODiaGothicTextStyle.bold(
                  fontSize: 14,
                  color: AppColorStyles.textSecondary,
                ),
              ),
              if (showCounter && maxLength != null && controller != null)
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: controller!,
                  builder: (context, value, child) {
                    return Text(
                      '${value.text.length}/$maxLength',
                      style: PretendardTextStyle.regular(
                        fontSize: 12,
                        color: AppColorStyles.textHint,
                      ),
                    );
                  },
                ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        CustomTextField(
          hint: hint,
          errorText: errorText,
          controller: controller,
          onChanged: onChanged,
          maxLines: maxLines,
          minLines: minLines,
          maxLength: maxLength,
          enabled: enabled,
          keyboardType: TextInputType.multiline,
          textInputAction: TextInputAction.newline,
          contentPadding: const EdgeInsets.all(16),
        ),
      ],
    );
  }
}

/// 라벨이 필드 안에 떠있는 스타일의 TextField
class FloatingLabelTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final String? errorText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool enabled;

  const FloatingLabelTextField({
    super.key,
    required this.label,
    this.hint,
    this.errorText,
    this.controller,
    this.onChanged,
    this.obscureText = false,
    this.keyboardType,
    this.suffixIcon,
    this.prefixIcon,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null && errorText!.isNotEmpty;

    return TextField(
      controller: controller,
      onChanged: onChanged,
      obscureText: obscureText,
      keyboardType: keyboardType,
      enabled: enabled,
      style: PretendardTextStyle.regular(
        fontSize: 16,
        color: AppColorStyles.textPrimary,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: PretendardTextStyle.regular(
          fontSize: 16,
          color: AppColorStyles.textHint,
        ),
        floatingLabelStyle: PretendardTextStyle.medium(
          fontSize: 14,
          color: hasError ? AppColorStyles.warning : AppColorStyles.primary100,
        ),
        hintText: hint,
        hintStyle: PretendardTextStyle.regular(
          fontSize: 16,
          color: AppColorStyles.textHint,
        ),
        errorText: errorText,
        errorStyle: PretendardTextStyle.regular(
          fontSize: 12,
          color: AppColorStyles.warning,
        ),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColorStyles.gray3),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColorStyles.gray3),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: AppColorStyles.primary100,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColorStyles.warning),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: AppColorStyles.warning,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}


// ============= Preview 함수들 =============

/// 기본 TextField
@Preview(name: 'Basic TextField')
Widget previewBasicTextField() {
  return MaterialApp(
    home: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: CustomTextField(
          label: '이름',
          hint: '이름을 입력하세요',
          controller: TextEditingController(),
        ),
      ),
    ),
  );
}

/// 다양한 상태의 TextField
@Preview(name: 'TextField States')
Widget previewTextFieldStates() {
  return MaterialApp(
    home: Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomTextField(
              label: '일반 상태',
              hint: '텍스트를 입력하세요',
              controller: TextEditingController(),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: '입력된 상태',
              hint: '텍스트를 입력하세요',
              controller: TextEditingController(text: '안녕하세요'),
            ),
            const SizedBox(height: 16),
            const CustomTextField(
              label: '비활성화',
              hint: '입력 불가',
              enabled: false,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: '에러 상태',
              hint: '텍스트를 입력하세요',
              errorText: '필수 입력 항목입니다',
              controller: TextEditingController(),
            ),
          ],
        ),
      ),
    ),
  );
}

/// 아이콘이 있는 TextField
@Preview(name: 'TextField with Icons')
Widget previewTextFieldWithIcons() {
  return MaterialApp(
    home: Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomTextField(
              label: '이메일',
              hint: 'email@example.com',
              prefixIcon: const Icon(Icons.email_outlined),
              controller: TextEditingController(),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: '전화번호',
              hint: '010-1234-5678',
              prefixIcon: const Icon(Icons.phone_outlined),
              suffixIcon: const Icon(Icons.check_circle, color: Colors.green),
              controller: TextEditingController(text: '010-1234-5678'),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: '검색',
              hint: '검색어를 입력하세요',
              suffixIcon: const Icon(Icons.search),
              controller: TextEditingController(),
            ),
          ],
        ),
      ),
    ),
  );
}

/// PasswordTextField
@Preview(name: 'Password TextField')
Widget previewPasswordTextField() {
  return MaterialApp(
    home: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PasswordTextField(
              label: '비밀번호',
              hint: '비밀번호를 입력하세요',
              controller: TextEditingController(),
            ),
            const SizedBox(height: 16),
            PasswordTextField(
              label: '비밀번호 확인',
              hint: '비밀번호를 다시 입력하세요',
              errorText: '비밀번호가 일치하지 않습니다',
              controller: TextEditingController(),
            ),
          ],
        ),
      ),
    ),
  );
}

/// TextArea
@Preview(name: 'TextArea')
Widget previewTextArea() {
  return MaterialApp(
    home: Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextArea(
              label: '내용',
              hint: '내용을 입력하세요',
              maxLength: 500,
              controller: TextEditingController(),
            ),
            const SizedBox(height: 16),
            TextArea(
              label: '자기소개',
              hint: '자기소개를 작성해주세요',
              maxLength: 200,
              controller: TextEditingController(
                text: '안녕하세요! 저는 여행을 좋아하는 개발자입니다.',
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// FloatingLabelTextField
@Preview(name: 'Floating Label TextField')
Widget previewFloatingLabelTextField() {
  return MaterialApp(
    home: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FloatingLabelTextField(
              label: '이름',
              controller: TextEditingController(),
            ),
            const SizedBox(height: 16),
            FloatingLabelTextField(
              label: '이메일',
              keyboardType: TextInputType.emailAddress,
              prefixIcon: const Icon(Icons.email_outlined),
              controller: TextEditingController(text: 'user@example.com'),
            ),
            const SizedBox(height: 16),
            const FloatingLabelTextField(
              label: '전화번호',
              errorText: '올바른 전화번호를 입력하세요',
              keyboardType: TextInputType.phone,
            ),
          ],
        ),
      ),
    ),
  );
}

/// 다양한 키보드 타입
@Preview(name: 'Keyboard Types')
Widget previewKeyboardTypes() {
  return MaterialApp(
    home: Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomTextField(
              label: '이메일',
              hint: 'email@example.com',
              keyboardType: TextInputType.emailAddress,
              controller: TextEditingController(),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: '전화번호',
              hint: '010-0000-0000',
              keyboardType: TextInputType.phone,
              controller: TextEditingController(),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: '숫자',
              hint: '숫자만 입력',
              keyboardType: TextInputType.number,
              controller: TextEditingController(),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'URL',
              hint: 'https://example.com',
              keyboardType: TextInputType.url,
              controller: TextEditingController(),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Helper Text가 있는 TextField
@Preview(name: 'TextField with Helper Text')
Widget previewTextFieldWithHelper() {
  return MaterialApp(
    home: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTextField(
              label: '닉네임',
              hint: '닉네임을 입력하세요',
              helperText: '2-10자의 한글, 영문, 숫자만 사용 가능합니다',
              controller: TextEditingController(),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: '비밀번호',
              hint: '비밀번호를 입력하세요',
              helperText: '8자 이상, 영문/숫자/특수문자 조합',
              obscureText: true,
              controller: TextEditingController(),
            ),
          ],
        ),
      ),
    ),
  );
}

/// 로그인 폼 예시
@Preview(name: 'Login Form Example')
Widget previewLoginForm() {
  return MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: const Text('로그인'),
      ),
      body: SingleChildScrollView( // 👈 필수
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch, // 👈 추가
          children: [
            const SizedBox(height: 60), // 👈 상단 여백으로 중앙 효과
            const Text(
              '환영합니다!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center, // 👈 추가
            ),
            const SizedBox(height: 8),
            const Text(
              '계정에 로그인하세요',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center, // 👈 추가
            ),
            const SizedBox(height: 40),
            CustomTextField(
              label: '이메일',
              hint: 'email@example.com',
              keyboardType: TextInputType.emailAddress,
              prefixIcon: const Icon(Icons.email_outlined),
              controller: TextEditingController(),
            ),
            const SizedBox(height: 16),
            PasswordTextField(
              label: '비밀번호',
              hint: '비밀번호를 입력하세요',
              controller: TextEditingController(),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                child: const Text('로그인'),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// 프로필 작성 폼 예시
@Preview(name: 'Profile Form Example')
Widget previewProfileForm() {
  return MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: const Text('프로필 작성'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomTextField(
              label: '닉네임',
              hint: '닉네임을 입력하세요',
              controller: TextEditingController(),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: '이메일',
              hint: 'email@example.com',
              keyboardType: TextInputType.emailAddress,
              suffixIcon: const Icon(Icons.check_circle, color: Colors.green),
              controller: TextEditingController(text: 'user@example.com'),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: '전화번호',
              hint: '010-0000-0000',
              keyboardType: TextInputType.phone,
              controller: TextEditingController(),
            ),
            const SizedBox(height: 16),
            TextArea(
              label: '자기소개',
              hint: '자신을 소개해주세요',
              maxLength: 200,
              controller: TextEditingController(),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('저장'),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Read-only TextField
@Preview(name: 'Read-only TextField')
Widget previewReadOnlyTextField() {
  return MaterialApp(
    home: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTextField(
              label: '날짜 선택',
              hint: '날짜를 선택하세요',
              readOnly: true,
              suffixIcon: const Icon(Icons.calendar_today),
              controller: TextEditingController(text: '2024-01-15'),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: '시간 선택',
              hint: '시간을 선택하세요',
              readOnly: true,
              suffixIcon: const Icon(Icons.access_time),
              controller: TextEditingController(text: '14:30'),
            ),
          ],
        ),
      ),
    ),
  );
}

/// 모든 TextField 변형 비교
@Preview(name: 'All TextField Variants')
Widget previewAllTextFieldVariants() {
  return MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: const Text('TextField 변형들'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Custom TextField',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            CustomTextField(
              label: '기본',
              hint: '입력하세요',
              controller: TextEditingController(),
            ),
            const SizedBox(height: 24),
            const Text(
              'Password TextField',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            PasswordTextField(
              label: '비밀번호',
              controller: TextEditingController(),
            ),
            const SizedBox(height: 24),
            const Text(
              'Text Area',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextArea(
              label: '내용',
              hint: '여러 줄 입력',
              maxLength: 200,
              controller: TextEditingController(),
            ),
            const SizedBox(height: 24),
            const Text(
              'Floating Label TextField',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            FloatingLabelTextField(
              label: '이름',
              controller: TextEditingController(),
            ),
          ],
        ),
      ),
    ),
  );
}