# 🧩 Component (Widget) 설계 가이드

## ✅ 목적
Component는 재사용 가능한 UI 조각으로,
화면을 구성하는 작은 단위의 Widget을 독립적으로 관리합니다.

---

## 🧱 설계 원칙
- **재사용성**: 여러 화면에서 사용 가능하도록 설계
- **단일 책임**: 하나의 명확한 역할만 수행
- **독립성**: 외부 의존성 최소화
- **구성 가능성**: 작은 Component를 조합하여 큰 Component 구성

---

## ✅ 파일 구조 및 위치

### 1. 화면별 Widget (Feature Widget)
```
lib/
└── features/
    └── {feature_name}/
        └── presentation/
            └── {screen_name}/
                └── widgets/                    # 화면별 Widget ✨
                    ├── companion_card.dart
                    ├── companion_filter_chip.dart
                    └── ...
```

### 2. 공통 Widget (Shared Widget)
```
lib/
└── shared/
    └── widgets/                               # 공통 Widget ✨
        ├── buttons/
        │   ├── primary_button.dart
        │   └── outline_button.dart
        ├── inputs/
        │   ├── custom_text_field.dart
        │   └── search_bar.dart
        ├── loading/
        │   └── loading_indicator.dart
        └── error/
            └── error_widget.dart
```

📎 전체 폴더 구조는 `folder.md` 참고

---

## ✅ Component 종류

### 1. Stateless Widget (상태 없음)
**사용 시기:** 입력값만으로 UI 렌더링

```dart
// shared/widgets/buttons/primary_button.dart
import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isFullWidth;
  
  const PrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isFullWidth = true,
  });
  
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: isFullWidth ? double.infinity : null,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Text(text),
      ),
    );
  }
}
```

### 2. Stateful Widget (내부 상태 있음)
**사용 시기:** 애니메이션, 내부 상태 관리

```dart
// shared/widgets/inputs/expandable_text.dart
import 'package:flutter/material.dart';

class ExpandableText extends StatefulWidget {
  final String text;
  final int maxLines;
  
  const ExpandableText({
    super.key,
    required this.text,
    this.maxLines = 3,
  });
  
  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool _isExpanded = false;
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.text,
          maxLines: _isExpanded ? null : widget.maxLines,
          overflow: _isExpanded ? null : TextOverflow.ellipsis,
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              _isExpanded = !_isExpanded;
            });
          },
          child: Text(
            _isExpanded ? '접기' : '더보기',
            style: TextStyle(color: Theme.of(context).primaryColor),
          ),
        ),
      ],
    );
  }
}
```

### 3. Consumer Widget (Riverpod 사용)
**사용 시기:** Provider 데이터가 필요한 경우

```dart
// features/auth/presentation/widgets/user_avatar.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/user/user_entity.dart';
import '../auth_provider.dart';

class UserAvatar extends ConsumerWidget {
  final double size;
  final VoidCallback? onTap;
  
  const UserAvatar({
    super.key,
    this.size = 40,
    this.onTap,
  });
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(currentUserProvider);
    
    return userAsync.when(
      data: (user) => _buildAvatar(context, user),
      loading: () => _buildPlaceholder(),
      error: (_, __) => _buildPlaceholder(),
    );
  }
  
  Widget _buildAvatar(BuildContext context, UserEntity user) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: size / 2,
        backgroundImage: user.profileImage != null
            ? NetworkImage(user.profileImage!)
            : null,
        child: user.profileImage == null
            ? Text(user.nickname[0].toUpperCase())
            : null,
      ),
    );
  }
  
  Widget _buildPlaceholder() {
    return CircleAvatar(
      radius: size / 2,
      child: const Icon(Icons.person),
    );
  }
}
```

---

## ✅ 실전 예시

### 1. Card Component
```dart
// features/companion/presentation/companion_list/widgets/companion_card.dart
import 'package:flutter/material.dart';
import '../../../domain/companion_list/companion_entity.dart';

class CompanionCard extends StatelessWidget {
  final CompanionEntity companion;
  final VoidCallback? onTap;
  
  const CompanionCard({
    super.key,
    required this.companion,
    this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 상태 뱃지
              _buildStatusBadge(context),
              const SizedBox(height: 8),
              
              // 제목
              Text(
                companion.title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              
              // 경기 정보
              Row(
                children: [
                  Icon(Icons.sports_baseball, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    '${companion.homeTeam} vs ${companion.awayTeam}',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              
              // 날짜
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    _formatDate(companion.gameDate),
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              
              // 참가 인원
              _buildParticipantsBar(context),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildStatusBadge(BuildContext context) {
    final color = companion.isFull ? Colors.red : Colors.green;
    final text = companion.statusText;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
  
  Widget _buildParticipantsBar(BuildContext context) {
    final progress = companion.fillRate;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.people, size: 16, color: Colors.grey[600]),
            const SizedBox(width: 4),
            Text(
              '${companion.currentParticipants}/${companion.maxParticipants}명',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.grey[300],
          valueColor: AlwaysStoppedAnimation<Color>(
            companion.isFull ? Colors.red : Theme.of(context).primaryColor,
          ),
        ),
      ],
    );
  }
  
  String _formatDate(DateTime date) {
    return '${date.month}월 ${date.day}일 ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}
```

### 2. Empty State Component
```dart
// shared/widgets/empty/empty_view.dart
import 'package:flutter/material.dart';

class EmptyView extends StatelessWidget {
  final String? title;
  final String? message;
  final IconData? icon;
  final VoidCallback? onActionPressed;
  final String? actionText;
  
  const EmptyView({
    super.key,
    this.title,
    this.message,
    this.icon,
    this.onActionPressed,
    this.actionText,
  });
  
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon ?? Icons.inbox_outlined,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            if (title != null)
              Text(
                title!,
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
            if (message != null) ...[
              const SizedBox(height: 8),
              Text(
                message!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (onActionPressed != null && actionText != null) ...[
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: onActionPressed,
                child: Text(actionText!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// 사용 예시
EmptyView(
  title: '동행 모집글이 없습니다',
  message: '첫 번째 동행 모집글을 작성해보세요',
  icon: Icons.people_outline,
  actionText: '작성하기',
  onActionPressed: () => _navigateToCreate(context),
)
```

### 3. Loading Component
```dart
// shared/widgets/loading/loading_overlay.dart
import 'package:flutter/material.dart';

class LoadingOverlay extends StatelessWidget {
  final bool isLoading;
  final Widget child;
  final String? message;
  
  const LoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
    this.message,
  });
  
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Container(
            color: Colors.black54,
            child: Center(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircularProgressIndicator(),
                      if (message != null) ...[
                        const SizedBox(height: 16),
                        Text(message!),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
```

### 4. 입력 Component
```dart
// shared/widgets/inputs/custom_text_field.dart
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final String? errorText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final bool readOnly;
  final bool obscureText;
  final TextInputType? keyboardType;
  final int? maxLines;
  final int? maxLength;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  
  const CustomTextField({
    super.key,
    required this.label,
    this.hint,
    this.errorText,
    this.controller,
    this.onChanged,
    this.onTap,
    this.readOnly = false,
    this.obscureText = false,
    this.keyboardType,
    this.maxLines = 1,
    this.maxLength,
    this.suffixIcon,
    this.prefixIcon,
  });
  
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      onTap: onTap,
      readOnly: readOnly,
      obscureText: obscureText,
      keyboardType: keyboardType,
      maxLines: maxLines,
      maxLength: maxLength,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        errorText: errorText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
      ),
    );
  }
}
```

### 5. 필터 Chip Component
```dart
// features/companion/presentation/companion_list/widgets/filter_chip_group.dart
import 'package:flutter/material.dart';

class FilterChipGroup<T> extends StatelessWidget {
  final String label;
  final List<FilterChipItem<T>> items;
  final T? selected;
  final ValueChanged<T?> onChanged;
  
  const FilterChipGroup({
    super.key,
    required this.label,
    required this.items,
    required this.selected,
    required this.onChanged,
  });
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            // '전체' 칩
            FilterChip(
              label: const Text('전체'),
              selected: selected == null,
              onSelected: (value) {
                if (value) onChanged(null);
              },
            ),
            // 개별 칩들
            ...items.map((item) => FilterChip(
              label: Text(item.label),
              selected: selected == item.value,
              onSelected: (value) {
                if (value) onChanged(item.value);
              },
            )),
          ],
        ),
      ],
    );
  }
}

class FilterChipItem<T> {
  final String label;
  final T value;
  
  FilterChipItem({
    required this.label,
    required this.value,
  });
}

// 사용 예시
FilterChipGroup<String>(
  label: '팀',
  items: [
    FilterChipItem(label: '두산', value: '두산'),
    FilterChipItem(label: 'LG', value: 'LG'),
    FilterChipItem(label: 'KIA', value: 'KIA'),
  ],
  selected: state.team,
  onChanged: (team) {
    ref.read(filterProvider.notifier).setTeam(team);
  },
)
```

---

## ✅ Component 네이밍 규칙

| Component 타입 | 네이밍 패턴 | 예시 |
|---------------|-----------|------|
| Card | `{Name}Card` | `CompanionCard`, `TicketCard` |
| Button | `{Style}Button` | `PrimaryButton`, `OutlineButton` |
| Input | `{Name}Field` or `{Name}Input` | `CustomTextField`, `DatePickerField` |
| List Item | `{Name}Item` or `{Name}Tile` | `CompanionListItem`, `UserTile` |
| Dialog | `{Name}Dialog` | `ConfirmDialog`, `FilterDialog` |
| Bottom Sheet | `{Name}Sheet` | `FilterSheet`, `OptionSheet` |
| Loading | `Loading{Name}` | `LoadingIndicator`, `LoadingOverlay` |
| Empty State | `Empty{Name}` | `EmptyView`, `EmptyState` |
| Error | `Error{Name}` | `ErrorWidget`, `ErrorBanner` |

📎 네이밍 규칙 상세는 `naming.md` 참고

---

## ✅ Component 설계 패턴

### 1. Composition (조합)
작은 Component를 조합하여 큰 Component 구성

```dart
class CompanionDetailCard extends StatelessWidget {
  final CompanionEntity companion;
  
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          CompanionHeader(companion: companion),  // 작은 Component
          const Divider(),
          CompanionInfo(companion: companion),    // 작은 Component
          const Divider(),
          CompanionActions(companion: companion), // 작은 Component
        ],
      ),
    );
  }
}
```

### 2. Builder Pattern
복잡한 설정을 단계적으로

```dart
class CustomCard {
  Widget? title;
  Widget? subtitle;
  Widget? trailing;
  VoidCallback? onTap;
  
  CustomCard title(Widget widget) {
    this.title = widget;
    return this;
  }
  
  CustomCard subtitle(Widget widget) {
    this.subtitle = widget;
    return this;
  }
  
  CustomCard trailing(Widget widget) {
    this.trailing = widget;
    return this;
  }
  
  CustomCard onTap(VoidCallback callback) {
    this.onTap = callback;
    return this;
  }
  
  Widget build() {
    return Card(
      child: ListTile(
        title: title,
        subtitle: subtitle,
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }
}

// 사용
CustomCard()
  .title(Text('제목'))
  .subtitle(Text('부제목'))
  .trailing(Icon(Icons.arrow_forward))
  .onTap(() => print('tap'))
  .build()
```

### 3. Theme 활용
일관된 스타일 적용

```dart
class PrimaryButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      onPressed: onPressed,
      child: Text(text),
    );
  }
}
```

---

## ✅ 주의사항

### ❌ 하지 말아야 할 것

1. **Component에 비즈니스 로직**
```dart
// ❌ 피하기
class CompanionCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // ❌ Component에서 비즈니스 로직 금지
    final isAvailable = companion.currentParticipants < companion.maxParticipants &&
                       companion.gameDate.isAfter(DateTime.now());
    
    return Card(...);
  }
}

// ✅ Entity에서 처리
class CompanionEntity {
  bool get isAvailable => !isFull && isUpcoming;
}

class CompanionCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Text(companion.isAvailable ? '참가 가능' : '참가 불가'),
    );
  }
}
```

2. **너무 많은 파라미터**
```dart
// ❌ 피하기
class MyCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String description;
  final String imageUrl;
  final String buttonText;
  final VoidCallback onButtonPressed;
  final VoidCallback onCardTapped;
  // ... 15개의 파라미터
}

// ✅ 데이터 클래스로 그룹핑
class MyCardData {
  final String title;
  final String subtitle;
  final String description;
  final String imageUrl;
}

class MyCard extends StatelessWidget {
  final MyCardData data;
  final VoidCallback onTap;
}
```

3. **Component에서 직접 Provider 읽기 (가능하면 피하기)**
```dart
// ⚠️ 가능하면 피하기
class MyCard extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Component가 Provider에 의존
    final user = ref.watch(currentUserProvider);
    return Card(...);
  }
}

// ✅ 데이터를 파라미터로 받기
class MyCard extends StatelessWidget {
  final UserEntity user;  // 명시적 의존성
  
  @override
  Widget build(BuildContext context) {
    return Card(...);
  }
}

// Screen에서 Provider 읽기
class MyScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    return MyCard(user: user);
  }
}
```

---

## ✅ 테스트 가능한 Component

```dart
// testable_button.dart
class TestableButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Key? testKey;  // 테스트용 Key
  
  const TestableButton({
    super.key,
    required this.text,
    this.onPressed,
    this.testKey,
  });
  
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      key: testKey,  // 테스트에서 찾기 쉽게
      onPressed: onPressed,
      child: Text(text),
    );
  }
}

// 테스트 코드
testWidgets('TestableButton test', (tester) async {
  bool pressed = false;
  
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: TestableButton(
          testKey: const Key('test_button'),
          text: 'Click me',
          onPressed: () => pressed = true,
        ),
      ),
    ),
  );
  
  await tester.tap(find.byKey(const Key('test_button')));
  
  expect(pressed, true);
});
```

---

## 📎 관련 문서
- **폴더 구조**: `folder.md`
- **네이밍 규칙**: `naming.md`
- **Screen 설계**: `screen.md`
- **State 설계**: `state.md`
- **Provider 설계**: `provider.md`
