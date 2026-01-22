# 🔄 State 설계 가이드

## ✅ 목적
State는 UI의 현재 상태를 표현하는 불변 객체로,
Freezed를 사용하여 타입 안전하고 예측 가능한 상태 관리를 구현합니다.

---

## 🧱 설계 원칙
- **불변성**: Freezed로 immutable 객체 생성
- **명확성**: 모든 가능한 상태를 명시적으로 정의
- **타입 안전**: Union Type으로 상태 전환 보장
- **단순성**: UI에 필요한 최소한의 데이터만 포함

---

## ✅ 파일 구조 및 위치

```
lib/
└── features/
    └── {feature_name}/
        └── presentation/
            └── {screen_name}/
                ├── {screen_name}_state.dart         # State 정의
                ├── {screen_name}_state.freezed.dart # Freezed 생성
                ├── {screen_name}_provider.dart      # Notifier
                └── {screen_name}_screen.dart        # Screen
```

📎 전체 폴더 구조는 `folder.md` 참고

---

## ✅ State 패턴 종류

### 1. Union State (비동기 작업)
**사용 시기:** API 호출, 데이터 로딩이 있는 경우

```dart
// features/companion/presentation/companion_list/companion_list_state.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/companion_list/companion_entity.dart';

part 'companion_list_state.freezed.dart';

@freezed
class CompanionListState with _$CompanionListState {
  // 초기 상태
  const factory CompanionListState.initial() = _Initial;
  
  // 로딩 중
  const factory CompanionListState.loading() = _Loading;
  
  // 데이터 로드 완료
  const factory CompanionListState.loaded({
    required List<CompanionEntity> companions,
    required bool hasMore,
    required int currentPage,
  }) = _Loaded;
  
  // 에러 발생
  const factory CompanionListState.error({
    required String message,
  }) = _Error;
  
  // 빈 데이터
  const factory CompanionListState.empty() = _Empty;
}
```

### 2. Data State (복잡한 폼/필터)
**사용 시기:** 여러 필드를 관리할 때

```dart
// features/companion/presentation/companion_create/companion_create_state.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'companion_create_state.freezed.dart';

@freezed
class CompanionCreateState with _$CompanionCreateState {
  const factory CompanionCreateState({
    @Default('') String title,
    @Default('') String content,
    DateTime? gameDate,
    @Default('') String homeTeam,
    @Default('') String awayTeam,
    @Default('') String stadium,
    @Default(4) int maxParticipants,
    @Default(false) bool isSubmitting,
    String? errorMessage,
  }) = _CompanionCreateState;
}
```

### 3. Hybrid State (Union + Data)
**사용 시기:** 로딩 상태 + 복잡한 데이터 관리

```dart
// features/ticket/presentation/ticket_scan/ticket_scan_state.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/ticket_scan/ticket_entity.dart';

part 'ticket_scan_state.freezed.dart';

@freezed
class TicketScanState with _$TicketScanState {
  const factory TicketScanState.initial() = _Initial;
  
  const factory TicketScanState.capturing() = _Capturing;
  
  const factory TicketScanState.processing({
    required double progress,
  }) = _Processing;
  
  const factory TicketScanState.result({
    required TicketEntity ticket,
    required bool isEditing,
    String? editedGameDate,
    String? editedHomeTeam,
    String? editedAwayTeam,
    String? editedSeatInfo,
  }) = _Result;
  
  const factory TicketScanState.error({
    required String message,
    bool canRetry = true,
  }) = _Error;
}
```

---

## ✅ State 네이밍 규칙

### 기본 State 이름
| 상태 | 네이밍 | 설명 |
|-----|--------|-----|
| 초기 | `.initial()` | 화면 진입 직후 |
| 로딩 | `.loading()` | 데이터 로딩 중 |
| 성공 | `.loaded(data)` | 데이터 로드 완료 |
| 에러 | `.error(message)` | 에러 발생 |
| 빈 값 | `.empty()` | 데이터 없음 |

### 추가 State 이름 (필요시)
| 상태 | 네이밍 | 사용 예시 |
|-----|--------|---------|
| 진행 중 | `.processing()` | OCR 처리, 업로드 |
| 완료 | `.completed()` | 작업 완료 |
| 대기 | `.idle()` | 사용자 입력 대기 |
| 검증 | `.validating()` | 폼 검증 중 |
| 제출 중 | `.submitting()` | 서버 전송 중 |
| 성공 | `.success()` | 작업 성공 |

📎 네이밍 규칙 상세는 `naming.md` 참고

---

## ✅ 실전 예시

### 1. 동행 목록 State (페이지네이션)
```dart
// features/companion/presentation/companion_list/companion_list_state.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/companion_list/companion_entity.dart';

part 'companion_list_state.freezed.dart';

@freezed
class CompanionListState with _$CompanionListState {
  const factory CompanionListState.initial() = _Initial;
  
  const factory CompanionListState.loading() = _Loading;
  
  const factory CompanionListState.loaded({
    required List<CompanionEntity> companions,
    required bool hasMore,          // 더 불러올 데이터 있는지
    required int currentPage,       // 현재 페이지
    @Default(false) bool isLoadingMore,  // 추가 로딩 중
  }) = _Loaded;
  
  const factory CompanionListState.error({
    required String message,
  }) = _Error;
  
  const factory CompanionListState.empty() = _Empty;
}
```

### 2. 동행 상세 State (복합 상태)
```dart
// features/companion/presentation/companion_detail/companion_detail_state.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/companion_detail/companion_entity.dart';

part 'companion_detail_state.freezed.dart';

@freezed
class CompanionDetailState with _$CompanionDetailState {
  const factory CompanionDetailState.initial() = _Initial;
  
  const factory CompanionDetailState.loading() = _Loading;
  
  const factory CompanionDetailState.loaded({
    required CompanionEntity companion,
    @Default(false) bool isJoining,      // 참가 버튼 로딩
    @Default(false) bool isCanceling,    // 취소 버튼 로딩
    @Default(false) bool isDeleting,     // 삭제 버튼 로딩
  }) = _Loaded;
  
  const factory CompanionDetailState.joined({
    required CompanionEntity companion,
  }) = _Joined;
  
  const factory CompanionDetailState.canceled({
    required CompanionEntity companion,
  }) = _Canceled;
  
  const factory CompanionDetailState.error({
    required String message,
  }) = _Error;
}
```

### 3. 필터 State (순수 데이터)
```dart
// features/companion/presentation/companion_list/companion_filter_state.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'companion_filter_state.freezed.dart';

@freezed
class CompanionFilterState with _$CompanionFilterState {
  const factory CompanionFilterState({
    String? team,           // 팀 필터
    String? stadium,        // 경기장 필터
    DateTime? date,         // 날짜 필터
    String? search,         // 검색어
    @Default(false) bool showOnlyAvailable,  // 모집중만 보기
  }) = _CompanionFilterState;
}
```

### 4. 폼 State (입력 검증)
```dart
// features/auth/presentation/registration/registration_state.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'registration_state.freezed.dart';

@freezed
class RegistrationState with _$RegistrationState {
  const factory RegistrationState({
    @Default('') String email,
    @Default('') String password,
    @Default('') String passwordConfirm,
    @Default('') String nickname,
    String? favoriteTeam,
    
    // 검증 상태
    String? emailError,
    String? passwordError,
    String? passwordConfirmError,
    String? nicknameError,
    
    // UI 상태
    @Default(false) bool isSubmitting,
    @Default(false) bool isPasswordVisible,
    @Default(false) bool isPasswordConfirmVisible,
    
    // 결과
    String? errorMessage,
  }) = _RegistrationState;
  
  const RegistrationState._();
  
  // 검증 헬퍼
  bool get isValid => 
      emailError == null &&
      passwordError == null &&
      passwordConfirmError == null &&
      nicknameError == null &&
      email.isNotEmpty &&
      password.isNotEmpty &&
      nickname.isNotEmpty;
}
```

---

## ✅ State 사용 패턴

### 1. when() - 모든 상태 처리
```dart
// Screen에서 사용
@override
Widget build(BuildContext context, WidgetRef ref) {
  final state = ref.watch(companionListNotifierProvider);
  
  return Scaffold(
    body: state.when(
      initial: () => const SizedBox.shrink(),
      loading: () => const LoadingIndicator(),
      loaded: (companions, hasMore, page, isLoadingMore) => ListView.builder(
        itemCount: companions.length,
        itemBuilder: (context, index) => CompanionCard(
          companion: companions[index],
        ),
      ),
      error: (message) => ErrorWidget(message: message),
      empty: () => const EmptyWidget(message: '동행 모집글이 없습니다'),
    ),
  );
}
```

### 2. maybeWhen() - 일부 상태만 처리
```dart
state.maybeWhen(
  loaded: (companions, hasMore, page, isLoadingMore) {
    return ListView.builder(
      itemCount: companions.length,
      itemBuilder: (context, index) => CompanionCard(
        companion: companions[index],
      ),
    );
  },
  orElse: () => const LoadingIndicator(),
);
```

### 3. map() - 타입 안전한 패턴 매칭
```dart
state.map(
  initial: (_) => const SizedBox.shrink(),
  loading: (_) => const LoadingIndicator(),
  loaded: (loadedState) {
    // loadedState.companions 접근 가능
    return ListView.builder(
      itemCount: loadedState.companions.length,
      itemBuilder: (context, index) => CompanionCard(
        companion: loadedState.companions[index],
      ),
    );
  },
  error: (errorState) => ErrorWidget(message: errorState.message),
  empty: (_) => const EmptyWidget(),
);
```

### 4. 조건부 렌더링
```dart
// Data State의 경우
if (state.isSubmitting) {
  return const LoadingIndicator();
}

if (state.errorMessage != null) {
  return ErrorBanner(message: state.errorMessage!);
}

return MyForm(state: state);
```

---

## ✅ copyWith 활용

### Data State 업데이트
```dart
// Notifier에서
class CompanionCreateNotifier extends _$CompanionCreateNotifier {
  void updateTitle(String title) {
    state = state.copyWith(title: title);
  }
  
  void updateGameDate(DateTime date) {
    state = state.copyWith(gameDate: date);
  }
  
  void setError(String message) {
    state = state.copyWith(
      errorMessage: message,
      isSubmitting: false,
    );
  }
  
  void clearError() {
    state = state.copyWith(errorMessage: null);
  }
}
```

### Loaded State 업데이트
```dart
// 페이지네이션 추가 로딩
state.maybeMap(
  loaded: (loadedState) {
    state = loadedState.copyWith(isLoadingMore: true);
  },
  orElse: () {},
);

// 데이터 추가
state.maybeMap(
  loaded: (loadedState) {
    state = loadedState.copyWith(
      companions: [...loadedState.companions, ...newCompanions],
      currentPage: loadedState.currentPage + 1,
      hasMore: newCompanions.length >= pageSize,
      isLoadingMore: false,
    );
  },
  orElse: () {},
);
```

---

## ✅ 복잡한 State 관리 패턴

### 1. 다중 비동기 작업
```dart
@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = _Initial;
  
  const factory ProfileState.loading() = _Loading;
  
  const factory ProfileState.loaded({
    required UserEntity user,
    @Default(false) bool isUpdatingProfile,
    @Default(false) bool isUploadingImage,
    @Default(false) bool isChangingPassword,
    String? updateError,
    String? uploadError,
    String? passwordError,
  }) = _Loaded;
  
  const factory ProfileState.error({
    required String message,
  }) = _Error;
}
```

### 2. 단계별 진행 상태
```dart
@freezed
class TicketScanState with _$TicketScanState {
  const factory TicketScanState.initial() = _Initial;
  
  const factory TicketScanState.capturing() = _Capturing;
  
  const factory TicketScanState.uploading({
    required double progress,
  }) = _Uploading;
  
  const factory TicketScanState.processing() = _Processing;
  
  const factory TicketScanState.validating({
    required TicketEntity ticket,
  }) = _Validating;
  
  const factory TicketScanState.result({
    required TicketEntity ticket,
  }) = _Result;
  
  const factory TicketScanState.error({
    required String message,
    required TicketScanErrorType errorType,
  }) = _Error;
}

enum TicketScanErrorType {
  camera,
  upload,
  ocr,
  validation,
}
```

### 3. 낙관적 업데이트 (Optimistic Update)
```dart
@freezed
class CompanionDetailState with _$CompanionDetailState {
  const factory CompanionDetailState.loaded({
    required CompanionEntity companion,
    CompanionEntity? optimisticCompanion,  // 낙관적 업데이트용
    @Default(false) bool isJoining,
  }) = _Loaded;
}

// Notifier에서
Future<void> joinCompanion() async {
  state.maybeMap(
    loaded: (loadedState) {
      // 1. 낙관적 업데이트 (UI 즉시 반영)
      final optimistic = loadedState.companion.copyWith(
        currentParticipants: loadedState.companion.currentParticipants + 1,
      );
      
      state = loadedState.copyWith(
        optimisticCompanion: optimistic,
        isJoining: true,
      );
    },
    orElse: () {},
  );
  
  try {
    // 2. 실제 API 호출
    final updated = await ref.read(joinCompanionUseCaseProvider)(companionId);
    
    // 3. 성공 - 실제 데이터로 교체
    state.maybeMap(
      loaded: (loadedState) {
        state = loadedState.copyWith(
          companion: updated,
          optimisticCompanion: null,
          isJoining: false,
        );
      },
      orElse: () {},
    );
  } catch (e) {
    // 4. 실패 - 롤백
    state.maybeMap(
      loaded: (loadedState) {
        state = loadedState.copyWith(
          optimisticCompanion: null,
          isJoining: false,
        );
      },
      orElse: () {},
    );
    
    // 에러 표시
    showError(e.toString());
  }
}
```

---

## ✅ State 설계 체크리스트

### ✓ 올바른 State 설계
- [ ] 모든 가능한 상태를 명시적으로 정의했는가?
- [ ] 불가능한 상태를 표현할 수 없는가?
- [ ] UI에 필요한 최소한의 데이터만 포함했는가?
- [ ] 계산 가능한 값은 getter로 처리했는가?
- [ ] nullable 필드를 최소화했는가?

### ✗ 피해야 할 패턴
```dart
// ❌ 불가능한 상태 표현 가능
@freezed
class BadState with _$BadState {
  const factory BadState({
    bool isLoading,
    bool hasError,
    List<Item>? data,
    String? errorMessage,
  }) = _BadState;
}
// 문제: isLoading=true, hasError=true, data=null 가능
// 이런 상태는 논리적으로 불가능해야 함

// ✅ Union으로 명확하게
@freezed
class GoodState with _$GoodState {
  const factory GoodState.loading() = _Loading;
  const factory GoodState.loaded(List<Item> data) = _Loaded;
  const factory GoodState.error(String message) = _Error;
}
// 한 번에 하나의 상태만 가능
```

---

## ✅ 주의사항

### ❌ 하지 말아야 할 것

1. **State에 로직 포함**
```dart
// ❌ 피하기
@freezed
class CompanionListState with _$CompanionListState {
  const factory CompanionListState.loaded({
    required List<CompanionEntity> companions,
  }) = _Loaded;
  
  // ❌ State에 비즈니스 로직 금지
  List<CompanionEntity> getAvailableCompanions() {
    return companions.where((c) => !c.isFull).toList();
  }
}

// ✅ Notifier나 Entity에서 처리
class CompanionListNotifier extends _$CompanionListNotifier {
  List<CompanionEntity> getAvailableCompanions() {
    return state.maybeMap(
      loaded: (s) => s.companions.where((c) => !c.isFull).toList(),
      orElse: () => [],
    );
  }
}
```

2. **너무 많은 필드**
```dart
// ❌ 피하기 - 너무 많은 필드
@freezed
class BadFormState with _$BadFormState {
  const factory BadFormState({
    required String field1,
    required String field2,
    // ... 20개의 필드
    required String field20,
  }) = _BadFormState;
}

// ✅ 그룹핑
@freezed
class GoodFormState with _$GoodFormState {
  const factory GoodFormState({
    required PersonalInfo personalInfo,
    required AddressInfo addressInfo,
    required ContactInfo contactInfo,
  }) = _GoodFormState;
}
```

---

## 📎 관련 문서
- **폴더 구조**: `folder.md`
- **네이밍 규칙**: `naming.md`
- **Provider 설계**: `provider.md`
- **Screen 설계**: `screen.md`
- **Component 설계**: `component.md`
