import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_color_styles.dart';
import '../../../core/theme/app_fonts.dart';
import 'package:flutter/widget_previews.dart';

/// 앱 전체에서 사용하는 커스텀 AppBar
///
/// 사용 예시:
/// ```dart
/// Scaffold(
///   appBar: CustomAppBar(
///     title: '동행 모집',
///     actions: [
///       IconButton(
///         icon: Icon(Icons.search),
///         onPressed: () {},
///       ),
///     ],
///   ),
///   body: ...,
/// )
/// ```
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? titleWidget;
  final bool centerTitle;
  final List<Widget>? actions;
  final Widget? leading;
  final bool automaticallyImplyLeading;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double elevation;
  final VoidCallback? onBackPressed;
  final PreferredSizeWidget? bottom;
  final SystemUiOverlayStyle? systemOverlayStyle;

  const CustomAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.centerTitle = true,
    this.actions,
    this.leading,
    this.automaticallyImplyLeading = true,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation = 0,
    this.onBackPressed,
    this.bottom,
    this.systemOverlayStyle,
  });

  @override
  Size get preferredSize => Size.fromHeight(
        kToolbarHeight + (bottom?.preferredSize.height ?? 0),
      );

  @override
  Widget build(BuildContext context) {
    final effectiveBackgroundColor = backgroundColor ?? AppColorStyles.white;
    final effectiveForegroundColor = foregroundColor ?? AppColorStyles.black;

    return AppBar(
      title: titleWidget ?? _buildTitle(effectiveForegroundColor),
      centerTitle: centerTitle,
      actions: actions,
      leading: leading ?? _buildLeading(context, effectiveForegroundColor),
      automaticallyImplyLeading: automaticallyImplyLeading,
      backgroundColor: effectiveBackgroundColor,
      foregroundColor: effectiveForegroundColor,
      elevation: elevation,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      bottom: bottom,
      systemOverlayStyle: systemOverlayStyle ??
          SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: effectiveBackgroundColor == AppColorStyles.white
                ? Brightness.dark
                : Brightness.light,
            statusBarBrightness: effectiveBackgroundColor == AppColorStyles.white
                ? Brightness.light
                : Brightness.dark,
          ),
    );
  }

  Widget? _buildTitle(Color color) {
    if (title == null) return null;
    return Text(
      title!,
      style: KBODiaGothicTextStyle.medium(
        fontSize: 18,
        color: color,
      ),
    );
  }

  Widget? _buildLeading(BuildContext context, Color color) {
    if (leading != null) return leading;
    if (!automaticallyImplyLeading) return null;

    final canPop = Navigator.of(context).canPop();
    if (!canPop) return null;

    return IconButton(
      icon: Icon(Icons.arrow_back_ios, color: color, size: 22),
      onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
    );
  }
}

/// 검색 기능이 포함된 AppBar
class SearchAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String hintText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onClear;
  final bool autofocus;
  final Color? backgroundColor;

  const SearchAppBar({
    super.key,
    this.hintText = '검색어를 입력하세요',
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.autofocus = false,
    this.backgroundColor,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? AppColorStyles.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios, size: 22),
        color: AppColorStyles.black,
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: TextField(
        controller: controller,
        autofocus: autofocus,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        style: KBODiaGothicTextStyle.medium(
          fontSize: 16,
          color: AppColorStyles.black,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: PretendardTextStyle.regular(
            fontSize: 16,
            color: AppColorStyles.gray3,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
      ),
      actions: [
        if (controller != null && controller!.text.isNotEmpty)
          IconButton(
            icon: const Icon(Icons.close, size: 22),
            color: AppColorStyles.gray2,
            onPressed: () {
              controller?.clear();
              onClear?.call();
            },
          ),
        IconButton(
          icon: const Icon(Icons.search, size: 24),
          color: AppColorStyles.primary100,
          onPressed: () => onSubmitted?.call(controller?.text ?? ''),
        ),
      ],
    );
  }
}

/// 탭이 있는 AppBar
class TabbedAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final List<Tab> tabs;
  final TabController tabController;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final Color? indicatorColor;
  final Color? labelColor;
  final Color? unselectedLabelColor;

  const TabbedAppBar({
    super.key,
    this.title,
    required this.tabs,
    required this.tabController,
    this.actions,
    this.backgroundColor,
    this.indicatorColor,
    this.labelColor,
    this.unselectedLabelColor,
  });

  @override
  Size get preferredSize =>
      const Size.fromHeight(kToolbarHeight + kTextTabBarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: title != null
          ? Text(
              title!,
              style: KBODiaGothicTextStyle.medium(
                fontSize: 18,
                color: AppColorStyles.black,
              ),
            )
          : null,
      backgroundColor: backgroundColor ?? AppColorStyles.white,
      foregroundColor: AppColorStyles.black,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      actions: actions,
      bottom: TabBar(
        controller: tabController,
        tabs: tabs,
        indicatorColor: indicatorColor ?? AppColorStyles.primary100,
        indicatorWeight: 3,
        labelColor: labelColor ?? AppColorStyles.primary100,
        unselectedLabelColor: unselectedLabelColor ?? AppColorStyles.gray2,
        labelStyle: KBODiaGothicTextStyle.medium(fontSize: 14),
        unselectedLabelStyle: KBODiaGothicTextStyle.medium(fontSize: 14),
      ),
    );
  }
}

/// 투명 배경의 AppBar (이미지 위에 사용)
class TransparentAppBar extends StatelessWidget implements PreferredSizeWidget {
  final List<Widget>? actions;
  final Widget? leading;
  final bool automaticallyImplyLeading;
  final VoidCallback? onBackPressed;
  final Color iconColor;

  const TransparentAppBar({
    super.key,
    this.actions,
    this.leading,
    this.automaticallyImplyLeading = true,
    this.onBackPressed,
    this.iconColor = Colors.white,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: leading ?? _buildLeading(context),
      automaticallyImplyLeading: automaticallyImplyLeading,
      actions: actions,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );
  }

  Widget? _buildLeading(BuildContext context) {
    if (leading != null) return leading;
    if (!automaticallyImplyLeading) return null;

    final canPop = Navigator.of(context).canPop();
    if (!canPop) return null;

    return IconButton(
      icon: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.3),
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.arrow_back_ios_new, color: iconColor, size: 18),
      ),
      onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
    );
  }
}

@Preview(name: 'Basic AppBar')
Widget previewBasicAppBar() {
  return const MaterialApp(
    home: Scaffold(
      appBar: CustomAppBar(
        title: '동행 모집',
      ),
      body: Center(child: Text('Content')),
    ),
  );
}

/// Actions가 있는 AppBar
@Preview(name: 'AppBar with Actions')
Widget previewAppBarWithActions() {
  return MaterialApp(
    home: Scaffold(
      appBar: CustomAppBar(
        title: '설정',
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: const Center(child: Text('Content')),
    ),
  );
}

/// 검색 AppBar 미리보기
@Preview(name: 'Search AppBar')
Widget previewSearchAppBar() {
  return MaterialApp(
    home: Scaffold(
      appBar: SearchAppBar(
        hintText: '여행지를 검색하세요',
        controller: TextEditingController(text: '제주도'),
      ),
      body: const Center(child: Text('Search Results')),
    ),
  );
}

/// 탭이 있는 AppBar 미리보기
@Preview(name: 'Tabbed AppBar')
Widget previewTabbedAppBar() {
  return MaterialApp(
    home: DefaultTabController(
      length: 3,
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: TabbedAppBar(
              title: '카테고리',
              tabs: const [
                Tab(text: '전체'),
                Tab(text: '국내'),
                Tab(text: '해외'),
              ],
              tabController: DefaultTabController.of(context),
            ),
            body: const TabBarView(
              children: [
                Center(child: Text('전체')),
                Center(child: Text('국내')),
                Center(child: Text('해외')),
              ],
            ),
          );
        },
      ),
    ),
  );
}

/// 투명 AppBar 미리보기
@Preview(name: 'Transparent AppBar')
Widget previewTransparentAppBar() {
  return MaterialApp(
    home: Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const TransparentAppBar(
        actions: [
          Icon(Icons.favorite_border, color: Colors.white),
          SizedBox(width: 16),
          Icon(Icons.share, color: Colors.white),
          SizedBox(width: 16),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.purple],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: const Center(
          child: Text(
            'Beautiful Image',
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
        ),
      ),
    ),
  );
}

/// 다크모드 AppBar 미리보기
@Preview(
  name: 'Dark Mode AppBar',
  brightness: Brightness.dark,
)
Widget previewDarkAppBar() {
  return MaterialApp(
    theme: ThemeData.dark(),
    home: Scaffold(
      appBar: CustomAppBar(
        title: '다크 모드',
        backgroundColor: Colors.grey[900],
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
        ],
      ),
      body: const Center(child: Text('Dark Mode Content')),
    ),
  );
}

/// 여러 크기의 AppBar 비교
@Preview(name: 'AppBar - Small', size: Size(375, 120))
@Preview(name: 'AppBar - Medium', size: Size(768, 120))
@Preview(name: 'AppBar - Large', size: Size(1024, 120))
Widget previewAppBarSizes() {
  return const MaterialApp(
    home: Scaffold(
      appBar: CustomAppBar(
        title: '반응형 테스트',
      ),
      body: Center(child: Text('Responsive Test')),
    ),
  );
}