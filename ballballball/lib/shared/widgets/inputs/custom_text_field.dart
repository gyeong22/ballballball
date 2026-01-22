import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_color_styles.dart';
import '../../../core/theme/app_fonts.dart';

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
            style: PretendardTextStyle.medium(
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
                style: PretendardTextStyle.medium(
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
