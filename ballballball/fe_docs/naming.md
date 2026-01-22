# 🏷️ 네이밍 규칙 가이드

## ✅ 목적
일관된 네이밍 규칙을 통해 코드의 가독성을 높이고,
팀원 간 원활한 협업과 빠른 코드 이해를 가능하게 합니다.

---

## 🧱 기본 원칙
- **명확성**: 이름만 보고도 역할을 알 수 있어야 함
- **일관성**: 같은 종류는 같은 패턴 사용
- **간결성**: 불필요하게 길지 않게
- **영어 사용**: 한글 변수명 사용 금지

---

## ✅ 케이스별 규칙

### 파일명 (snake_case)
```dart
login_screen.dart           // ✅ 올바름
loginScreen.dart            // ❌ 틀림
LoginScreen.dart            // ❌ 틀림
```

### 클래스명 (PascalCase)
```dart
class LoginScreen {}        // ✅ 올바름
class loginScreen {}        // ❌ 틀림
class login_screen {}       // ❌ 틀림
```

### 변수명/함수명 (camelCase)
```dart
String userName;            // ✅ 올바름
void getUserData() {}       // ✅ 올바름

String user_name;           // ❌ 틀림
void get_user_data() {}     // ❌ 틀림
```

### 상수 (lowerCamelCase)
```dart
const maxRetryCount = 3;    // ✅ 올바름
const apiBaseUrl = 'https://api.example.com';  // ✅ 올바름

const MAX_RETRY_COUNT = 3;  // ❌ 틀림 (Dart는 UPPER_CASE 지양)
```

### Private 멤버 (언더스코어 prefix)
```dart
String _privateField;       // ✅ 올바름
void _privateMethod() {}    // ✅ 올바름

String privateField;        // ❌ public으로 노출됨
```

---

## ✅ 레이어별 네이밍 규칙

### 1. Entity (Domain Layer)
```dart
// 파일명: {name}_entity.dart
// 클래스명: {Name}Entity

// ✅ 예시
// 파일: user_entity.dart
class UserEntity {
  final int id;
  final String email;
  final String nickname;
}

// 파일: companion_entity.dart
class CompanionEntity {
  final int id;
  final String title;
  final DateTime gameDate;
}
```

**네이밍 팁:**
- 비즈니스 도메인 용어 사용
- 복수형보다 단수형 선호 (`User` not `Users`)
- 명확한 의미 전달 (`UserProfile` not `Data`)

---

### 2. DTO (Data Layer)
```dart
// 파일명: {name}_dto.dart
// 클래스명: {Name}Dto

// ✅ 예시
// 파일: login_dto.dart
@freezed
class LoginDto with _$LoginDto {
  const factory LoginDto({
    required int id,
    required String email,
    required String token,
  }) = _LoginDto;
  
  factory LoginDto.fromJson(Map<String, dynamic> json) =>
      _$LoginDtoFromJson(json);
}

// 파일: companion_dto.dart
@freezed
class CompanionDto with _$CompanionDto {
  const factory CompanionDto({
    required int id,
    required String title,
    required String gameDate,  // String (API 응답)
  }) = _CompanionDto;
}
```

**네이밍 팁:**
- API 응답 구조와 필드명 일치
- 반드시 `Dto` suffix 붙이기
- JSON 키와 동일한 필드명 사용

---

### 3. Mapper
```dart
// 파일명: {name}_mapper.dart
// 클래스명: {Name}Mapper
// 메서드명: toEntity, fromEntity, toEntityList

// ✅ 예시
// 파일: companion_mapper.dart
class CompanionMapper {
  // DTO → Entity
  static CompanionEntity toEntity(CompanionDto dto) {
    return CompanionEntity(
      id: dto.id,
      title: dto.title,
      gameDate: DateTime.parse(dto.gameDate),
    );
  }
  
  // List 변환
  static List<CompanionEntity> toEntityList(List<CompanionDto> dtos) {
    return dtos.map((dto) => toEntity(dto)).toList();
  }
  
  // Entity → DTO (필요시)
  static CompanionDto fromEntity(CompanionEntity entity) {
    return CompanionDto(
      id: entity.id,
      title: entity.title,
      gameDate: entity.gameDate.toIso8601String(),
    );
  }
}
```

**메서드 네이밍 규칙:**
| 메서드명 | 용도 | 시그니처 |
|---------|------|---------|
| `toEntity` | DTO → Entity | `static Entity toEntity(Dto dto)` |
| `fromEntity` | Entity → DTO | `static Dto fromEntity(Entity entity)` |
| `toEntityList` | DTO List → Entity List | `static List<Entity> toEntityList(List<Dto>)` |
| `fromEntityList` | Entity List → DTO List | `static List<Dto> fromEntityList(List<Entity>)` |

---

### 4. Repository
```dart
// 파일명: {name}_repository.dart (인터페이스)
// 파일명: {name}_repository_impl.dart (구현)
// 클래스명: {Name}Repository, {Name}RepositoryImpl

// ✅ 인터페이스
// 파일: companion_repository.dart
abstract interface class CompanionRepository {
  Future<List<CompanionEntity>> getCompanions({
    int page = 0,
    int size = 20,
  });
  
  Future<CompanionEntity> getCompanionById(int id);
  
  Future<CompanionEntity> createCompanion(CompanionEntity companion);
}

// ✅ 구현
// 파일: companion_repository_impl.dart
class CompanionRepositoryImpl implements CompanionRepository {
  final CompanionDataSource _dataSource;
  
  @override
  Future<List<CompanionEntity>> getCompanions({
    int page = 0,
    int size = 20,
  }) async {
    final dtos = await _dataSource.fetchCompanions(page: page, size: size);
    return CompanionMapper.toEntityList(dtos);
  }
}
```

**메서드 네이밍 규칙:**
| 작업 | 메서드명 패턴 | 예시 |
|-----|-------------|------|
| 조회 (단건) | `get{Name}By{Param}` | `getUserById`, `getCompanionById` |
| 조회 (목록) | `get{Names}` | `getCompanions`, `getUsers` |
| 생성 | `create{Name}` | `createCompanion`, `createUser` |
| 수정 | `update{Name}` | `updateCompanion`, `updateProfile` |
| 삭제 | `delete{Name}` | `deleteCompanion`, `deleteUser` |
| 검색 | `search{Names}` | `searchCompanions`, `searchUsers` |

---

### 5. DataSource
```dart
// 파일명: {name}_data_source.dart (인터페이스)
// 파일명: {name}_data_source_impl.dart (구현)
// 클래스명: {Name}DataSource, {Name}DataSourceImpl

// ✅ 인터페이스
// 파일: companion_data_source.dart
abstract interface class CompanionDataSource {
  Future<List<CompanionDto>> fetchCompanions({
    int page = 0,
    int size = 20,
  });
  
  Future<CompanionDto> fetchCompanionById(int id);
}

// ✅ 구현
// 파일: companion_data_source_impl.dart
class CompanionDataSourceImpl implements CompanionDataSource {
  final Dio _dio;
  
  @override
  Future<List<CompanionDto>> fetchCompanions({
    int page = 0,
    int size = 20,
  }) async {
    final response = await _dio.get(
      '/api/companions',
      queryParameters: {'page': page, 'size': size},
    );
    
    return (response.data['data']['content'] as List)
        .map((json) => CompanionDto.fromJson(json))
        .toList();
  }
}
```

**메서드 네이밍 규칙:**
| 작업 | 메서드명 패턴 | 예시 |
|-----|-------------|------|
| 조회 | `fetch{Name}` | `fetchUser`, `fetchCompanion` |
| 생성 | `post{Name}` | `postCompanion`, `postUser` |
| 수정 | `put{Name}` | `putCompanion`, `putProfile` |
| 삭제 | `delete{Name}` | `deleteCompanion`, `deleteUser` |

**차이점:**
- Repository는 `get`, `create`, `update` 사용
- DataSource는 `fetch`, `post`, `put` 사용

---

### 6. State (Presentation Layer)
```dart
// 파일명: {name}_state.dart
// 클래스명: {Name}State

// ✅ Union State (Freezed)
// 파일: companion_list_state.dart
@freezed
class CompanionListState with _$CompanionListState {
  const factory CompanionListState.initial() = _Initial;
  const factory CompanionListState.loading() = _Loading;
  const factory CompanionListState.loaded(
    List<CompanionEntity> companions,
  ) = _Loaded;
  const factory CompanionListState.error(String message) = _Error;
}

// ✅ Data State (Freezed)
// 파일: companion_filter_state.dart
@freezed
class CompanionFilterState with _$CompanionFilterState {
  const factory CompanionFilterState({
    String? team,
    String? stadium,
    DateTime? date,
    String? search,
  }) = _CompanionFilterState;
}
```

**State 네이밍 패턴:**
| 상태 타입 | 네이밍 | 용도 |
|---------|-------|------|
| 초기 | `.initial()` | 초기 상태 |
| 로딩 | `.loading()` | 데이터 로딩 중 |
| 성공 | `.loaded(data)` | 데이터 로드 완료 |
| 에러 | `.error(message)` | 에러 발생 |
| 빈 값 | `.empty()` | 데이터 없음 |

---

### 7. Provider (Riverpod)
```dart
// 파일명: {name}_provider.dart
// Provider명: {name}Provider

// ✅ StateNotifier Provider
// 파일: companion_list_provider.dart
@riverpod
class CompanionListNotifier extends _$CompanionListNotifier {
  @override
  CompanionListState build() {
    loadCompanions();
    return const CompanionListState.initial();
  }
  
  Future<void> loadCompanions() async {
    // ...
  }
}

// ✅ 일반 Provider
@riverpod
CompanionRepository companionRepository(CompanionRepositoryRef ref) {
  final dataSource = ref.watch(companionDataSourceProvider);
  return CompanionRepositoryImpl(dataSource);
}

@riverpod
Dio dio(DioRef ref) {
  return Dio(BaseOptions(
    baseUrl: 'https://api.example.com',
  ));
}
```

**Provider 네이밍 규칙:**
| Provider 타입 | 네이밍 패턴 | 예시 |
|--------------|-----------|------|
| StateNotifier | `{Name}Notifier` | `CompanionListNotifier` |
| Repository | `{name}Repository` | `companionRepository` |
| DataSource | `{name}DataSource` | `companionDataSource` |
| Service | `{name}Service` | `authService` |
| 일반 값 | `{name}` | `dio`, `storage` |

---

### 8. Screen
```dart
// 파일명: {name}_screen.dart
// 클래스명: {Name}Screen

// ✅ 예시
// 파일: companion_list_screen.dart
class CompanionListScreen extends ConsumerWidget {
  const CompanionListScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(companionListNotifierProvider);
    
    return Scaffold(
      appBar: AppBar(title: const Text('동행 모집')),
      body: state.when(
        initial: () => const SizedBox(),
        loading: () => const LoadingIndicator(),
        loaded: (companions) => _buildList(companions),
        error: (message) => ErrorWidget(message: message),
      ),
    );
  }
}
```

**Screen 네이밍 규칙:**
- 반드시 `Screen` suffix 붙이기
- 페이지 단위로 네이밍
- 예: `LoginScreen`, `CompanionListScreen`, `TicketScanScreen`

---

### 9. Widget
```dart
// 파일명: {name}_widget.dart
// 클래스명: {Name}Widget (또는 suffix 없이)

// ✅ 재사용 가능한 위젯
// 파일: companion_card.dart
class CompanionCard extends StatelessWidget {
  final CompanionEntity companion;
  
  const CompanionCard({
    Key? key,
    required this.companion,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(companion.title),
        subtitle: Text(companion.gameDate.toString()),
      ),
    );
  }
}

// 파일: primary_button.dart
class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  
  const PrimaryButton({
    Key? key,
    required this.text,
    this.onPressed,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(text),
    );
  }
}
```

**Widget 네이밍 팁:**
- 일반적으로 `Widget` suffix 생략
- 명확한 목적을 나타내는 이름 사용
- 예: `CompanionCard`, `PrimaryButton`, `SearchBar`

---

## ✅ Boolean 변수 네이밍

```dart
// ✅ 올바른 Boolean 네이밍
bool isLoading;             // 상태
bool hasError;              // 보유 여부
bool canEdit;               // 가능 여부
bool shouldUpdate;          // 필요 여부

// ❌ 피해야 할 네이밍
bool loading;               // 의미 불명확
bool error;                 // 에러 객체와 혼동
bool edit;                  // 동사로 혼동
```

**패턴:**
| Prefix | 의미 | 예시 |
|--------|-----|------|
| `is` | 상태 | `isLoading`, `isVisible`, `isEnabled` |
| `has` | 보유 | `hasData`, `hasError`, `hasPermission` |
| `can` | 가능 | `canEdit`, `canDelete`, `canSubmit` |
| `should` | 필요 | `shouldUpdate`, `shouldRefresh` |

---

## ✅ 컬렉션 네이밍

```dart
// ✅ 복수형 사용
List<User> users;
List<Companion> companions;
Map<String, User> userMap;

// ❌ 단수형 (혼란 유발)
List<User> user;
List<Companion> companion;
```

---

## ✅ 콜백 함수 네이밍

```dart
// ✅ on + 동사과거형
VoidCallback? onPressed;
ValueChanged<String>? onChanged;
VoidCallback? onTap;
VoidCallback? onCompleted;

// ✅ 또는 동사원형
VoidCallback? handlePress;
ValueChanged<String>? handleChange;
```

---

## ✅ 금지 사항

### ❌ 축약어 사용 자제
```dart
// ❌ 피하기
String usr;
String msg;
int cnt;

// ✅ 명확하게
String user;
String message;
int count;
```

### ❌ 헝가리안 표기법 금지
```dart
// ❌ 피하기
String strName;
int intAge;
List<User> lstUsers;

// ✅ 타입 생략
String name;
int age;
List<User> users;
```

### ❌ 의미 없는 이름 금지
```dart
// ❌ 피하기
var data;
var temp;
var obj;

// ✅ 의미 있는 이름
var userData;
var tempUserData;
var userObject;
```

---

## 📎 관련 문서
- **폴더 구조**: `folder.md`
- **DTO 설계**: `dto.md`
- **Mapper 설계**: `mapper.md`
- **Repository 설계**: `repository.md`
- **State 관리**: `state.md`
