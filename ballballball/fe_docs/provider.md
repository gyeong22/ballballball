# 🔌 Provider (Notifier) 설계 가이드

## ✅ 목적
Provider(Notifier)는 State를 관리하고 비즈니스 로직을 실행하는 ViewModel로,
UI와 Domain 레이어를 연결하는 중간 계층입니다.

---

## 🧱 설계 원칙
- **단일 책임**: 하나의 화면/기능에 대한 상태만 관리
- **불변 State**: State는 직접 수정하지 않고 새로운 State 생성
- **의존성 주입**: Repository, UseCase를 Riverpod로 주입
- **부수 효과 최소화**: State 변경만 담당, UI 로직은 Screen에서

---

## ✅ 파일 구조 및 위치

```
lib/
└── features/
    └── {feature_name}/
        └── presentation/
            └── {screen_name}/
                ├── {screen_name}_provider.dart      # Notifier ✨
                ├── {screen_name}_provider.g.dart    # 생성 파일
                ├── {screen_name}_state.dart         # State
                └── {screen_name}_screen.dart        # Screen
```

📎 전체 폴더 구조는 `folder.md` 참고

---

## ✅ Provider 종류

### 1. StateNotifierProvider (Union State용)
**사용 시기:** 비동기 작업, 여러 상태 전환

```dart
// features/companion/presentation/companion_list/companion_list_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/companion_list/companion_repository.dart';
import 'companion_list_state.dart';

part 'companion_list_provider.g.dart';

@riverpod
class CompanionListNotifier extends _$CompanionListNotifier {
  // 초기 상태 반환
  @override
  CompanionListState build() {
    loadCompanions();  // 자동 로드
    return const CompanionListState.initial();
  }
  
  // 데이터 로드
  Future<void> loadCompanions() async {
    state = const CompanionListState.loading();
    
    try {
      final repository = ref.read(companionRepositoryProvider);
      final companions = await repository.getCompanions();
      
      if (companions.isEmpty) {
        state = const CompanionListState.empty();
      } else {
        state = CompanionListState.loaded(
          companions: companions,
          hasMore: true,
          currentPage: 0,
        );
      }
    } catch (e) {
      state = CompanionListState.error(message: e.toString());
    }
  }
  
  // 새로고침
  Future<void> refresh() async {
    await loadCompanions();
  }
}
```

### 2. NotifierProvider (Data State용)
**사용 시기:** 폼, 필터 등 복잡한 데이터 관리

```dart
// features/companion/presentation/companion_create/companion_create_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/companion_create/usecases/create_companion_usecase.dart';
import 'companion_create_state.dart';

part 'companion_create_provider.g.dart';

@riverpod
class CompanionCreateNotifier extends _$CompanionCreateNotifier {
  @override
  CompanionCreateState build() {
    return const CompanionCreateState();  // 기본값
  }
  
  // 필드 업데이트
  void updateTitle(String title) {
    state = state.copyWith(title: title);
  }
  
  void updateContent(String content) {
    state = state.copyWith(content: content);
  }
  
  void updateGameDate(DateTime date) {
    state = state.copyWith(gameDate: date);
  }
  
  void updateTeam(String homeTeam, String awayTeam) {
    state = state.copyWith(
      homeTeam: homeTeam,
      awayTeam: awayTeam,
    );
  }
  
  // 검증
  bool validate() {
    String? error;
    
    if (state.title.isEmpty) {
      error = '제목을 입력해주세요';
    } else if (state.content.isEmpty) {
      error = '내용을 입력해주세요';
    } else if (state.gameDate == null) {
      error = '경기 날짜를 선택해주세요';
    }
    
    if (error != null) {
      state = state.copyWith(errorMessage: error);
      return false;
    }
    
    return true;
  }
  
  // 제출
  Future<void> submit() async {
    if (!validate()) return;
    
    state = state.copyWith(isSubmitting: true, errorMessage: null);
    
    try {
      final usecase = ref.read(createCompanionUseCaseProvider);
      final params = CreateCompanionParams(
        title: state.title,
        content: state.content,
        gameDate: state.gameDate!,
        homeTeam: state.homeTeam,
        awayTeam: state.awayTeam,
        stadium: state.stadium,
        maxParticipants: state.maxParticipants,
      );
      
      await usecase(params);
      
      // 성공 - Screen에서 Navigation 처리
      state = state.copyWith(isSubmitting: false);
      
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: e.toString(),
      );
    }
  }
}
```

### 3. FutureProvider (단순 비동기 데이터)
**사용 시기:** 단순 데이터 로드, 상태 전환 불필요

```dart
// features/companion/presentation/companion_detail/companion_detail_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/companion_detail/companion_entity.dart';
import '../../domain/companion_detail/companion_repository.dart';

part 'companion_detail_provider.g.dart';

@riverpod
Future<CompanionEntity> companionDetail(
  CompanionDetailRef ref,
  int companionId,
) async {
  final repository = ref.watch(companionRepositoryProvider);
  return await repository.getCompanionById(companionId);
}
```

### 4. StreamProvider (실시간 데이터)
**사용 시기:** WebSocket, Firebase 실시간 데이터

```dart
// features/chat/presentation/chat_room/chat_messages_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/chat/chat_message_entity.dart';
import '../../domain/chat/chat_repository.dart';

part 'chat_messages_provider.g.dart';

@riverpod
Stream<List<ChatMessageEntity>> chatMessages(
  ChatMessagesRef ref,
  int chatRoomId,
) {
  final repository = ref.watch(chatRepositoryProvider);
  return repository.watchMessages(chatRoomId);
}
```

---

## ✅ 실전 예시

### 1. 페이지네이션 Provider
```dart
// features/companion/presentation/companion_list/companion_list_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/companion_list/companion_repository.dart';
import 'companion_list_state.dart';

part 'companion_list_provider.g.dart';

@riverpod
class CompanionListNotifier extends _$CompanionListNotifier {
  static const _pageSize = 20;
  
  @override
  CompanionListState build() {
    loadCompanions();
    return const CompanionListState.initial();
  }
  
  Future<void> loadCompanions() async {
    state = const CompanionListState.loading();
    
    try {
      final repository = ref.read(companionRepositoryProvider);
      final companions = await repository.getCompanions(
        page: 0,
        size: _pageSize,
      );
      
      if (companions.isEmpty) {
        state = const CompanionListState.empty();
      } else {
        state = CompanionListState.loaded(
          companions: companions,
          hasMore: companions.length >= _pageSize,
          currentPage: 0,
        );
      }
    } catch (e) {
      state = CompanionListState.error(message: e.toString());
    }
  }
  
  // 다음 페이지 로드
  Future<void> loadMore() async {
    final currentState = state;
    
    // loaded 상태이고, 더 불러올 데이터가 있을 때만
    if (currentState is! _Loaded || !currentState.hasMore) return;
    
    // 이미 로딩 중이면 중복 요청 방지
    if (currentState.isLoadingMore) return;
    
    // 로딩 상태 표시
    state = currentState.copyWith(isLoadingMore: true);
    
    try {
      final repository = ref.read(companionRepositoryProvider);
      final nextPage = currentState.currentPage + 1;
      
      final newCompanions = await repository.getCompanions(
        page: nextPage,
        size: _pageSize,
      );
      
      state = currentState.copyWith(
        companions: [...currentState.companions, ...newCompanions],
        currentPage: nextPage,
        hasMore: newCompanions.length >= _pageSize,
        isLoadingMore: false,
      );
    } catch (e) {
      // 에러 발생 시 이전 상태 유지
      state = currentState.copyWith(isLoadingMore: false);
      // 에러 표시는 Screen에서 처리
    }
  }
  
  // 새로고침 (Pull-to-Refresh)
  Future<void> refresh() async {
    await loadCompanions();
  }
}
```

### 2. 필터와 함께 사용하는 Provider
```dart
// 필터 Provider
@riverpod
class CompanionFilterNotifier extends _$CompanionFilterNotifier {
  @override
  CompanionFilterState build() {
    return const CompanionFilterState();
  }
  
  void setTeam(String? team) {
    state = state.copyWith(team: team);
    // 필터 변경 시 목록 새로고침
    ref.invalidate(companionListNotifierProvider);
  }
  
  void setStadium(String? stadium) {
    state = state.copyWith(stadium: stadium);
    ref.invalidate(companionListNotifierProvider);
  }
  
  void setDate(DateTime? date) {
    state = state.copyWith(date: date);
    ref.invalidate(companionListNotifierProvider);
  }
  
  void reset() {
    state = const CompanionFilterState();
    ref.invalidate(companionListNotifierProvider);
  }
}

// 목록 Provider (필터 감지)
@riverpod
class CompanionListNotifier extends _$CompanionListNotifier {
  @override
  CompanionListState build() {
    // 필터 변경 감지
    ref.listen(companionFilterNotifierProvider, (previous, next) {
      loadCompanions();
    });
    
    loadCompanions();
    return const CompanionListState.initial();
  }
  
  Future<void> loadCompanions() async {
    state = const CompanionListState.loading();
    
    try {
      final repository = ref.read(companionRepositoryProvider);
      final filter = ref.read(companionFilterNotifierProvider);
      
      final companions = await repository.getCompanions(
        page: 0,
        size: 20,
        team: filter.team,
        stadium: filter.stadium,
        date: filter.date,
        search: filter.search,
      );
      
      state = companions.isEmpty
          ? const CompanionListState.empty()
          : CompanionListState.loaded(
              companions: companions,
              hasMore: true,
              currentPage: 0,
            );
    } catch (e) {
      state = CompanionListState.error(message: e.toString());
    }
  }
}
```

### 3. 낙관적 업데이트 Provider
```dart
// features/companion/presentation/companion_detail/companion_detail_provider.dart
@riverpod
class CompanionDetailNotifier extends _$CompanionDetailNotifier {
  @override
  CompanionDetailState build(int companionId) {
    loadCompanion();
    return const CompanionDetailState.initial();
  }
  
  Future<void> loadCompanion() async {
    state = const CompanionDetailState.loading();
    
    try {
      final repository = ref.read(companionRepositoryProvider);
      final companion = await repository.getCompanionById(companionId);
      
      state = CompanionDetailState.loaded(companion: companion);
    } catch (e) {
      state = CompanionDetailState.error(message: e.toString());
    }
  }
  
  // 낙관적 업데이트
  Future<bool> joinCompanion() async {
    final currentState = state;
    if (currentState is! _Loaded) return false;
    
    // 1. 낙관적 업데이트 (UI 즉시 반영)
    final optimisticCompanion = currentState.companion.copyWith(
      currentParticipants: currentState.companion.currentParticipants + 1,
    );
    
    state = currentState.copyWith(
      companion: optimisticCompanion,
      isJoining: true,
    );
    
    try {
      // 2. 실제 API 호출
      final usecase = ref.read(joinCompanionUseCaseProvider);
      final updated = await usecase(companionId);
      
      // 3. 성공 - 실제 데이터로 교체
      state = CompanionDetailState.joined(companion: updated);
      
      // 목록도 업데이트
      ref.invalidate(companionListNotifierProvider);
      
      return true;
      
    } catch (e) {
      // 4. 실패 - 원래 상태로 롤백
      state = currentState.copyWith(isJoining: false);
      
      // 에러 표시는 Screen에서
      return false;
    }
  }
}
```

### 4. 다중 작업 Provider
```dart
// features/profile/presentation/profile/profile_provider.dart
@riverpod
class ProfileNotifier extends _$ProfileNotifier {
  @override
  ProfileState build() {
    loadProfile();
    return const ProfileState.initial();
  }
  
  Future<void> loadProfile() async {
    state = const ProfileState.loading();
    
    try {
      final repository = ref.read(userRepositoryProvider);
      final user = await repository.getCurrentUser();
      
      state = ProfileState.loaded(user: user);
    } catch (e) {
      state = ProfileState.error(message: e.toString());
    }
  }
  
  // 프로필 수정
  Future<bool> updateProfile({
    required String nickname,
    String? bio,
  }) async {
    final currentState = state;
    if (currentState is! _Loaded) return false;
    
    state = currentState.copyWith(isUpdatingProfile: true);
    
    try {
      final repository = ref.read(userRepositoryProvider);
      final updated = await repository.updateProfile(
        nickname: nickname,
        bio: bio,
      );
      
      state = currentState.copyWith(
        user: updated,
        isUpdatingProfile: false,
      );
      
      return true;
    } catch (e) {
      state = currentState.copyWith(
        isUpdatingProfile: false,
        updateError: e.toString(),
      );
      return false;
    }
  }
  
  // 이미지 업로드
  Future<bool> uploadProfileImage(Uint8List imageData) async {
    final currentState = state;
    if (currentState is! _Loaded) return false;
    
    state = currentState.copyWith(isUploadingImage: true);
    
    try {
      final repository = ref.read(userRepositoryProvider);
      final imageUrl = await repository.uploadProfileImage(imageData);
      
      final updated = currentState.user.copyWith(profileImage: imageUrl);
      
      state = currentState.copyWith(
        user: updated,
        isUploadingImage: false,
      );
      
      return true;
    } catch (e) {
      state = currentState.copyWith(
        isUploadingImage: false,
        uploadError: e.toString(),
      );
      return false;
    }
  }
  
  // 비밀번호 변경
  Future<bool> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final currentState = state;
    if (currentState is! _Loaded) return false;
    
    state = currentState.copyWith(isChangingPassword: true);
    
    try {
      final repository = ref.read(authRepositoryProvider);
      await repository.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );
      
      state = currentState.copyWith(isChangingPassword: false);
      
      return true;
    } catch (e) {
      state = currentState.copyWith(
        isChangingPassword: false,
        passwordError: e.toString(),
      );
      return false;
    }
  }
}
```

---

## ✅ 네이밍 규칙

| Provider 타입 | 클래스명 패턴 | 예시 |
|--------------|-------------|------|
| StateNotifier | `{Name}Notifier` | `CompanionListNotifier` |
| Notifier | `{Name}Notifier` | `CompanionCreateNotifier` |
| FutureProvider | `{name}` (소문자 시작) | `companionDetail` |
| StreamProvider | `{name}` (소문자 시작) | `chatMessages` |
| Repository | `{name}Repository` | `companionRepository` |
| UseCase | `{name}UseCase` | `joinCompanionUseCase` |

📎 네이밍 규칙 상세는 `naming.md` 참고

---

## ✅ 메서드 네이밍 규칙

| 작업 | 메서드명 패턴 | 예시 |
|-----|-------------|------|
| 로드 | `load{Name}()` | `loadCompanions()`, `loadProfile()` |
| 새로고침 | `refresh()` | `refresh()` |
| 다음 페이지 | `loadMore()` | `loadMore()` |
| 생성 | `create{Name}()` | `createCompanion()` |
| 수정 | `update{Name}()` | `updateProfile()` |
| 삭제 | `delete{Name}()` | `deleteCompanion()` |
| 제출 | `submit()` | `submit()` |
| 필드 업데이트 | `update{Field}()` | `updateTitle()`, `updateContent()` |
| 검증 | `validate()` | `validate()` |
| 리셋 | `reset()` | `reset()` |

---

## ✅ ref 활용

### 1. 다른 Provider 읽기
```dart
@riverpod
class CompanionListNotifier extends _$CompanionListNotifier {
  @override
  CompanionListState build() {
    loadCompanions();
    return const CompanionListState.initial();
  }
  
  Future<void> loadCompanions() async {
    // Repository Provider 읽기
    final repository = ref.read(companionRepositoryProvider);
    
    // Filter Provider 읽기
    final filter = ref.read(companionFilterNotifierProvider);
    
    final companions = await repository.getCompanions(
      team: filter.team,
      stadium: filter.stadium,
    );
    
    // ...
  }
}
```

### 2. Provider 감지 (listen)
```dart
@override
CompanionListState build() {
  // 필터 변경 감지
  ref.listen(companionFilterNotifierProvider, (previous, next) {
    if (previous != next) {
      loadCompanions();
    }
  });
  
  loadCompanions();
  return const CompanionListState.initial();
}
```

### 3. Provider 무효화 (invalidate)
```dart
Future<void> joinCompanion() async {
  // ...
  
  // 성공 시 목록 Provider 새로고침
  ref.invalidate(companionListNotifierProvider);
}
```

### 4. 비동기 값 읽기 (watch)
```dart
@riverpod
Future<bool> canJoinCompanion(
  CanJoinCompanionRef ref,
  int companionId,
) async {
  // 비동기 Provider 감지
  final companion = await ref.watch(
    companionDetailProvider(companionId).future,
  );
  
  return !companion.isFull && companion.isUpcoming;
}
```

---

## ✅ 에러 처리

### 1. try-catch 기본 패턴
```dart
Future<void> loadCompanions() async {
  state = const CompanionListState.loading();
  
  try {
    final repository = ref.read(companionRepositoryProvider);
    final companions = await repository.getCompanions();
    
    state = CompanionListState.loaded(companions: companions);
  } catch (e) {
    state = CompanionListState.error(message: e.toString());
  }
}
```

### 2. 특정 에러 처리
```dart
Future<void> joinCompanion() async {
  try {
    final usecase = ref.read(joinCompanionUseCaseProvider);
    await usecase(companionId);
    
    state = CompanionDetailState.joined();
  } on CompanionFullException catch (e) {
    state = CompanionDetailState.error(message: '모집이 마감되었습니다');
  } on UnauthorizedException catch (e) {
    state = CompanionDetailState.error(message: '로그인이 필요합니다');
  } catch (e) {
    state = CompanionDetailState.error(message: '참가 중 오류가 발생했습니다');
  }
}
```

### 3. AsyncValue 활용 (FutureProvider)
```dart
// Screen에서
final companionAsync = ref.watch(companionDetailProvider(companionId));

return companionAsync.when(
  data: (companion) => CompanionDetailView(companion: companion),
  loading: () => const LoadingIndicator(),
  error: (error, stack) => ErrorWidget(message: error.toString()),
);
```

---

## ✅ 주의사항

### ❌ 하지 말아야 할 것

1. **UI 로직 포함**
```dart
// ❌ 피하기
class CompanionCreateNotifier extends _$CompanionCreateNotifier {
  Future<void> submit() async {
    // ...
    
    // ❌ Notifier에서 Navigation 금지
    Navigator.push(context, ...);
    
    // ❌ Notifier에서 Dialog 표시 금지
    showDialog(...);
  }
}

// ✅ Screen에서 처리
class CompanionCreateScreen extends ConsumerWidget {
  Future<void> _handleSubmit() async {
    final success = await ref
        .read(companionCreateNotifierProvider.notifier)
        .submit();
    
    if (success) {
      // Navigation은 Screen에서
      context.go('/companion/list');
      
      // Dialog도 Screen에서
      showDialog(
        context: context,
        builder: (_) => const SuccessDialog(),
      );
    }
  }
}
```

2. **State 직접 수정**
```dart
// ❌ 피하기
void updateTitle(String title) {
  state.title = title;  // ❌ 불변 객체라 불가능
}

// ✅ copyWith 사용
void updateTitle(String title) {
  state = state.copyWith(title: title);
}
```

3. **build()에서 비동기 작업**
```dart
// ❌ 피하기
@override
CompanionListState build() async {  // ❌ async 금지
  final companions = await repository.getCompanions();
  return CompanionListState.loaded(companions: companions);
}

// ✅ 별도 메서드로
@override
CompanionListState build() {
  loadCompanions();  // ✅ 별도 메서드 호출
  return const CompanionListState.initial();
}

Future<void> loadCompanions() async {
  // 비동기 작업
}
```

---

## 📎 관련 문서
- **폴더 구조**: `folder.md`
- **네이밍 규칙**: `naming.md`
- **State 설계**: `state.md`
- **Screen 설계**: `screen.md`
- **UseCase 설계**: `usecase.md`
- **Repository 설계**: `repository.md`
