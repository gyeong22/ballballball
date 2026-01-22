import 'package:flutter/widget_previews.dart';
import 'package:flutter/material.dart';
import '../../../core/theme/app_color_styles.dart';
import '../../../core/theme/app_fonts.dart';


/// 테두리가 있는 Outline 버튼
///
/// 사용 예시:
/// ```dart
/// OutlineButton(
///   text: '취소',
///   onPressed: () => Navigator.pop(context),
/// )
/// ```
class OutlineButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isFullWidth;
  final double? width;
  final double height;
  final double borderRadius;
  final Color? borderColor;
  final Color? textColor;
  final IconData? prefixIcon;
  final IconData? suffixIcon;

  const OutlineButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isFullWidth = true,
    this.width,
    this.height = 52,
    this.borderRadius = 12,
    this.borderColor,
    this.textColor,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveBorderColor = borderColor ?? AppColorStyles.primary100;
    final effectiveTextColor = textColor ?? AppColorStyles.primary100;

    return SizedBox(
      width: isFullWidth ? double.infinity : width,
      height: height,
      child: OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: effectiveTextColor,
          backgroundColor: AppColorStyles.white,
          disabledForegroundColor: AppColorStyles.gray3,
          elevation: 0,
          side: BorderSide(
            color: onPressed != null ? effectiveBorderColor : AppColorStyles.gray3,
            width: 1.5,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
        child: isLoading
            ? SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(effectiveTextColor),
                ),
              )
            : _buildContent(effectiveTextColor),
      ),
    );
  }

  Widget _buildContent(Color color) {
    if (prefixIcon == null && suffixIcon == null) {
      return Text(
        text,
        style: PretendardTextStyle.semiBold(
          fontSize: 16,
          color: color,
        ),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (prefixIcon != null) ...[
          Icon(prefixIcon, size: 20, color: color),
          const SizedBox(width: 8),
        ],
        Text(
          text,
          style: PretendardTextStyle.semiBold(
            fontSize: 16,
            color: color,
          ),
        ),
        if (suffixIcon != null) ...[
          const SizedBox(width: 8),
          Icon(suffixIcon, size: 20, color: color),
        ],
      ],
    );
  }
}

/// 작은 크기의 Outline 버튼
class OutlineButtonSmall extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Color? borderColor;
  final Color? textColor;
  final IconData? prefixIcon;

  const OutlineButtonSmall({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.borderColor,
    this.textColor,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return OutlineButton(
      text: text,
      onPressed: onPressed,
      isLoading: isLoading,
      isFullWidth: false,
      height: 40,
      borderRadius: 8,
      borderColor: borderColor,
      textColor: textColor,
      prefixIcon: prefixIcon,
    );
  }
}

/// 텍스트만 있는 버튼 (Outline 없이)
class TextOnlyButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? textColor;
  final IconData? prefixIcon;
  final IconData? suffixIcon;

  const TextOnlyButton({
    super.key,
    required this.text,
    this.onPressed,
    this.textColor,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveTextColor = textColor ?? AppColorStyles.primary100;

    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: effectiveTextColor,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (prefixIcon != null) ...[
            Icon(prefixIcon, size: 18, color: effectiveTextColor),
            const SizedBox(width: 6),
          ],
          Text(
            text,
            style: PretendardTextStyle.medium(
              fontSize: 14,
              color: effectiveTextColor,
            ),
          ),
          if (suffixIcon != null) ...[
            const SizedBox(width: 6),
            Icon(suffixIcon, size: 18, color: effectiveTextColor),
          ],
        ],
      ),
    );
  }
}



// ============= Preview 함수들 =============

/// 기본 OutlineButton
@Preview(name: 'Basic Outline Button')
Widget previewBasicOutlineButton() {
  return MaterialApp(
    home: Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: OutlineButton(
            text: '취소',
            onPressed: () {},
          ),
        ),
      ),
    ),
  );
}

/// 비활성화 상태
@Preview(name: 'Disabled Outline Button')
Widget previewDisabledOutlineButton() {
  return const MaterialApp(
    home: Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: OutlineButton(
            text: '비활성화',
            onPressed: null,
          ),
        ),
      ),
    ),
  );
}

/// 로딩 상태
@Preview(name: 'Loading Outline Button')
Widget previewLoadingOutlineButton() {
  return MaterialApp(
    home: Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: OutlineButton(
            text: '로딩중',
            onPressed: () {},
            isLoading: true,
          ),
        ),
      ),
    ),
  );
}

/// 아이콘이 있는 버튼들
@Preview(name: 'Outline Button with Icons')
Widget previewOutlineButtonWithIcons() {
  return MaterialApp(
    home: Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlineButton(
                text: '이전',
                prefixIcon: Icons.arrow_back,
                onPressed: () {},
              ),
              const SizedBox(height: 16),
              OutlineButton(
                text: '다음',
                suffixIcon: Icons.arrow_forward,
                onPressed: () {},
              ),
              const SizedBox(height: 16),
              OutlineButton(
                text: '공유하기',
                prefixIcon: Icons.share,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// 커스텀 색상 버튼들
@Preview(name: 'Custom Color Buttons')
Widget previewCustomColorButtons() {
  return MaterialApp(
    home: Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlineButton(
                text: '위험',
                borderColor: Colors.red,
                textColor: Colors.red,
                onPressed: () {},
              ),
              const SizedBox(height: 16),
              OutlineButton(
                text: '성공',
                borderColor: Colors.green,
                textColor: Colors.green,
                onPressed: () {},
              ),
              const SizedBox(height: 16),
              OutlineButton(
                text: '경고',
                borderColor: Colors.orange,
                textColor: Colors.orange,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// Small 버튼들
@Preview(name: 'Small Outline Buttons')
Widget previewSmallOutlineButtons() {
  return MaterialApp(
    home: Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              OutlineButtonSmall(
                text: '작은 버튼',
                onPressed: () {},
              ),
              OutlineButtonSmall(
                text: '필터',
                prefixIcon: Icons.filter_list,
                onPressed: () {},
              ),
              OutlineButtonSmall(
                text: '정렬',
                prefixIcon: Icons.sort,
                onPressed: () {},
              ),
              OutlineButtonSmall(
                text: '로딩',
                onPressed: () {},
                isLoading: true,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// TextOnly 버튼들
@Preview(name: 'Text Only Buttons')
Widget previewTextOnlyButtons() {
  return MaterialApp(
    home: Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextOnlyButton(
                text: '텍스트만',
                onPressed: () {},
              ),
              const SizedBox(height: 12),
              TextOnlyButton(
                text: '더보기',
                suffixIcon: Icons.arrow_forward_ios,
                onPressed: () {},
              ),
              const SizedBox(height: 12),
              TextOnlyButton(
                text: '이전',
                prefixIcon: Icons.arrow_back_ios,
                onPressed: () {},
              ),
              const SizedBox(height: 12),
              TextOnlyButton(
                text: '링크',
                textColor: Colors.blue,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// 다양한 너비 테스트
@Preview(name: 'Width Variations', size: Size(400, 300))
Widget previewWidthVariations() {
  return MaterialApp(
    home: Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlineButton(
                text: '전체 너비',
                isFullWidth: true,
                onPressed: () {},
              ),
              const SizedBox(height: 16),
              OutlineButton(
                text: '고정 너비',
                isFullWidth: false,
                width: 200,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// 버튼 조합 예시 (실제 사용 케이스)
@Preview(name: 'Button Combination Example')
Widget previewButtonCombination() {
  return MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: const Text('버튼 조합 예시'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            const Spacer(),
            const Text(
              '정말 삭제하시겠습니까?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              '삭제된 데이터는 복구할 수 없습니다.',
              style: TextStyle(fontSize: 14, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            OutlineButton(
              text: '취소',
              onPressed: () {},
            ),
            const SizedBox(height: 12),
            OutlineButton(
              text: '삭제',
              borderColor: Colors.red,
              textColor: Colors.red,
              onPressed: () {},
            ),
          ],
        ),
      ),
    ),
  );
}

/// 모든 상태 비교
@Preview(
  group: 'States',
  name: 'All States',
  size: Size(400, 600),
)
Widget previewAllStates() {
  return MaterialApp(
    home: Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('기본 상태', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              OutlineButton(text: '일반', onPressed: () {}),
              const SizedBox(height: 24),
              const Text('비활성화', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const OutlineButton(text: '비활성화', onPressed: null),
              const SizedBox(height: 24),
              const Text('로딩', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              OutlineButton(text: '로딩중', onPressed: () {}, isLoading: true),
              const SizedBox(height: 24),
              const Text('Small 사이즈', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(
                children: [
                  OutlineButtonSmall(text: '작음', onPressed: () {}),
                  const SizedBox(width: 12),
                  OutlineButtonSmall(text: '필터', prefixIcon: Icons.filter_list, onPressed: () {}),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}