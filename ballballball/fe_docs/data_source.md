# 🌐 DataSource 설계 가이드

## ✅ 목적
DataSource는 외부 데이터와의 연결 지점을 담당하며,
API 호출, Firebase 작업, LocalStorage 접근 등을 수행하는 실제 입출력 계층입니다.
Repository는 이 계층을 통해 데이터를 요청하고, 예외 상황을 처리합니다.

---

## 🧱 설계 원칙
- **항상 interface 정의 → 구현체 분리**
- 실제 API 기반 구현체 외에 Firebase 또는 목업 구현도 병행 가능
- **Exception은 그대로 throw, 가공은 Repository에서 처리**
- **Mock DataSource에서 상태 유지 시 `@Riverpod(keepAlive: true)` 필수**

---

## ✅ 파일 구조 및 위치

```
lib/
└── features/
    └── {feature_name}/
        └── data/
            └── {sub_feature}/
                └── data_source/
                    ├── {name}_data_source.dart                 # 인터페이스
                    ├── {name}_data_source_impl.dart            # 일반 API용
                    ├── {name}_firebase_data_source_impl.dart   # Firebase용
                    └── mock_{name}_data_source.dart            # 테스트용
```

📎 전체 폴더 구조 가이드는 `folder.md`

---

## ✅ 네이밍 및 클래스 구성

### 1. 인터페이스
```dart
// features/auth/data/login/data_source/login_data_source.dart
abstract interface class LoginDataSource {
  Future<LoginDto> fetchLogin(String email, String password);
  Future<void> logout();
}
```

### 2. 일반 API 구현체
```dart
// features/auth/data/login/data_source/login_data_source_impl.dart
import 'package:dio/dio.dart';
import '../login_dto.dart';
import 'login_data_source.dart';

class LoginDataSourceImpl implements LoginDataSource {
  final Dio _dio;
  
  LoginDataSourceImpl(this._dio);
  
  @override
  Future<LoginDto> fetchLogin(String email, String password) async {
    // ❌ try-catch 하지 않음 - 예외는 그대로 throw
    final response = await _dio.post(
      '/api/auth/login',
      data: {
        'email': email,
        'password': password,
      },
    );
    
    return LoginDto.fromJson(response.data['data']);
  }
  
  @override
  Future<void> logout() async {
    await _dio.post('/api/auth/logout');
  }
}
```

### 3. Firebase 구현체
```dart
// features/auth/data/login/data_source/login_firebase_data_source_impl.dart
import 'package:firebase_auth/firebase_auth.dart';
import '../login_dto.dart';
import 'login_data_source.dart';

class LoginFirebaseDataSourceImpl implements LoginDataSource {
  final FirebaseAuth _auth;
  
  LoginFirebaseDataSourceImpl(this._auth);
  
  @override
  Future<LoginDto> fetchLogin(String email, String password) async {
    // Firebase 인증
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    
    final user = credential.user!;
    
    // Firebase User → LoginDto 변환
    return LoginDto(
      id: user.uid.hashCode,
      email: user.email!,
      nickname: user.displayName ?? 'User',
      profileImage: user.photoURL,
      accessToken: await user.getIdToken() ?? '',
      refreshToken: await user.getIdToken(true) ?? '',
    );
  }
  
  @override
  Future<void> logout() async {
    await _auth.signOut();
  }
}
```

### 4. Mock 구현체
```dart
// features/auth/data/login/data_source/mock_login_data_source.dart
import '../login_dto.dart';
import 'login_data_source.dart';

class MockLoginDataSource implements LoginDataSource {
  @override
  Future<LoginDto> fetchLogin(String email, String password) async {
    // 테스트용 지연
    await Future.delayed(const Duration(seconds: 1));
    
    // 테스트 케이스
    if (password == 'wrong') {
      throw Exception('Invalid credentials');
    }
    
    return LoginDto(
      id: 1,
      email: email,
      nickname: 'MockUser',
      profileImage: null,
      accessToken: 'mock_access_token',
      refreshToken: 'mock_refresh_token',
    );
  }
  
  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
```

---

## ✅ 메서드 네이밍 규칙

| 작업 | 메서드명 패턴 | 예시 |
|-----|-------------|------|
| 조회 (GET) | `fetch{Name}` | `fetchUser`, `fetchCompanions` |
| 생성 (POST) | `post{Name}` | `postCompanion`, `postComment` |
| 수정 (PUT) | `put{Name}` | `putProfile`, `putCompanion` |
| 부분 수정 (PATCH) | `patch{Name}` | `patchProfile` |
| 삭제 (DELETE) | `delete{Name}` | `deleteCompanion`, `deleteComment` |

📎 메서드명 등의 네이밍 규칙은 `naming.md`

---

## ✅ 예외 처리 전략

### ⚠️ 중요: DataSource에서는 예외를 처리하지 않습니다!

```dart
// ❌ 잘못된 예시 - DataSource에서 try-catch 금지
class CompanionDataSourceImpl implements CompanionDataSource {
  @override
  Future<List<CompanionDto>> fetchCompanions() async {
    try {
      final response = await _dio.get('/api/companions');
      return (response.data as List)
          .map((json) => CompanionDto.fromJson(json))
          .toList();
    } catch (e) {
      // ❌ DataSource에서 예외 처리 금지
      throw Exception('Failed to fetch companions');
    }
  }
}

// ✅ 올바른 예시 - 예외를 그대로 throw
class CompanionDataSourceImpl implements CompanionDataSource {
  @override
  Future<List<CompanionDto>> fetchCompanions() async {
    // 예외는 그대로 throw (try-catch 없음)
    final response = await _dio.get('/api/companions');
    return (response.data['data']['content'] as List)
        .map((json) => CompanionDto.fromJson(json))
        .toList();
  }
}
```

**이유:**
- DataSource는 데이터를 가져오는 역할만 함
- 예외를 Failure로 변환하는 것은 Repository의 책임
- 여러 DataSource 구현체가 같은 예외 처리 로직을 중복하지 않기 위함

📎 예외 매핑 유틸은 `error.md`

---

## ✅ 실전 예시

### 1. 동행 모집 DataSource
```dart
// features/companion/data/companion_list/data_source/companion_data_source.dart
import '../companion_dto.dart';

abstract interface class CompanionDataSource {
  Future<List<CompanionDto>> fetchCompanions({
    int page = 0,
    int size = 20,
    String? team,
    String? stadium,
  });
  
  Future<CompanionDto> fetchCompanionById(int id);
  
  Future<CompanionDto> postCompanion(Map<String, dynamic> data);
  
  Future<void> deleteCompanion(int id);
}
```

```dart
// features/companion/data/companion_list/data_source/companion_data_source_impl.dart
import 'package:dio/dio.dart';
import '../companion_dto.dart';
import 'companion_data_source.dart';

class CompanionDataSourceImpl implements CompanionDataSource {
  final Dio _dio;
  
  CompanionDataSourceImpl(this._dio);
  
  @override
  Future<List<CompanionDto>> fetchCompanions({
    int page = 0,
    int size = 20,
    String? team,
    String? stadium,
  }) async {
    final response = await _dio.get(
      '/api/companions',
      queryParameters: {
        'page': page,
        'size': size,
        if (team != null) 'team': team,
        if (stadium != null) 'stadium': stadium,
      },
    );
    
    return (response.data['data']['content'] as List)
        .map((json) => CompanionDto.fromJson(json))
        .toList();
  }
  
  @override
  Future<CompanionDto> fetchCompanionById(int id) async {
    final response = await _dio.get('/api/companions/$id');
    return CompanionDto.fromJson(response.data['data']);
  }
  
  @override
  Future<CompanionDto> postCompanion(Map<String, dynamic> data) async {
    final response = await _dio.post('/api/companions', data: data);
    return CompanionDto.fromJson(response.data['data']);
  }
  
  @override
  Future<void> deleteCompanion(int id) async {
    await _dio.delete('/api/companions/$id');
  }
}
```

### 2. 티켓 스캔 DataSource
```dart
// features/ticket/data/ticket_scan/data_source/ticket_scan_data_source.dart
import 'dart:typed_data';
import '../ticket_ocr_dto.dart';

abstract interface class TicketScanDataSource {
  Future<TicketOcrDto> postTicketScan(Uint8List imageData);
  Future<TicketDto> postTicket(Map<String, dynamic> data);
}
```

```dart
// features/ticket/data/ticket_scan/data_source/ticket_scan_data_source_impl.dart
import 'dart:typed_data';
import 'package:dio/dio.dart';
import '../ticket_ocr_dto.dart';
import 'ticket_scan_data_source.dart';

class TicketScanDataSourceImpl implements TicketScanDataSource {
  final Dio _dio;
  
  TicketScanDataSourceImpl(this._dio);
  
  @override
  Future<TicketOcrDto> postTicketScan(Uint8List imageData) async {
    // Multipart 요청
    final formData = FormData.fromMap({
      'image': MultipartFile.fromBytes(
        imageData,
        filename: 'ticket.jpg',
      ),
    });
    
    final response = await _dio.post(
      '/api/tickets/scan',
      data: formData,
      options: Options(
        headers: {'Content-Type': 'multipart/form-data'},
      ),
    );
    
    return TicketOcrDto.fromJson(response.data['data']);
  }
  
  @override
  Future<TicketDto> postTicket(Map<String, dynamic> data) async {
    final response = await _dio.post('/api/tickets', data: data);
    return TicketDto.fromJson(response.data['data']);
  }
}
```

---

## ✅ Mock DataSource 구현 시 주의사항

### ⚠️ 상태 유지가 필요한 Mock DataSource

Mock DataSource에서 메모리 내 데이터를 관리하는 경우(CRUD 작업 시뮬레이션),
**반드시 `@Riverpod(keepAlive: true)`를 사용**하여 인스턴스를 유지해야 합니다.

#### ❌ 잘못된 예시 - 매번 새 인스턴스 생성으로 데이터 손실
```dart
@riverpod
CompanionDataSource companionDataSource(Ref ref) => MockCompanionDataSource();
```

#### ✅ 올바른 예시 - 인스턴스 유지로 데이터 보존
```dart
@Riverpod(keepAlive: true)
CompanionDataSource companionDataSource(Ref ref) => MockCompanionDataSource();
```

### Mock DataSource 내부 상태 관리
```dart
// features/companion/data/companion_list/data_source/mock_companion_data_source.dart
import '../companion_dto.dart';
import 'companion_data_source.dart';

class MockCompanionDataSource implements CompanionDataSource {
  // 메모리 내 데이터 저장
  final List<CompanionDto> _companions = [];
  bool _initialized = false;
  int _nextId = 1;
  
  // 초기화는 한 번만 수행
  Future<void> _initializeIfNeeded() async {
    if (_initialized) return;
    
    // 초기 Mock 데이터 설정
    _companions.addAll(_generateMockData());
    _initialized = true;
  }
  
  List<CompanionDto> _generateMockData() {
    return [
      CompanionDto(
        id: _nextId++,
        title: '5/15 두산 vs KIA 같이 보실분',
        content: '즐겁게 관람하실 분 찾습니다',
        gameDate: '2024-05-15T18:30:00',
        homeTeam: '두산',
        awayTeam: 'KIA',
        stadium: '잠실야구장',
        maxParticipants: 4,
        currentParticipants: 2,
        author: UserDto(id: 1, email: 'user@example.com', nickname: 'User1'),
        participants: [],
        createdAt: DateTime.now().toIso8601String(),
      ),
      // ... 더 많은 Mock 데이터
    ];
  }
  
  @override
  Future<List<CompanionDto>> fetchCompanions({
    int page = 0,
    int size = 20,
    String? team,
    String? stadium,
  }) async {
    await _initializeIfNeeded();
    
    // 필터링
    var filtered = List<CompanionDto>.from(_companions);
    
    if (team != null) {
      filtered = filtered.where((c) => 
        c.homeTeam == team || c.awayTeam == team
      ).toList();
    }
    
    if (stadium != null) {
      filtered = filtered.where((c) => c.stadium == stadium).toList();
    }
    
    // 페이지네이션
    final start = page * size;
    final end = (start + size).clamp(0, filtered.length);
    
    if (start >= filtered.length) return [];
    
    return filtered.sublist(start, end);
  }
  
  @override
  Future<CompanionDto> fetchCompanionById(int id) async {
    await _initializeIfNeeded();
    
    try {
      return _companions.firstWhere((c) => c.id == id);
    } catch (_) {
      throw Exception('Companion not found');
    }
  }
  
  @override
  Future<CompanionDto> postCompanion(Map<String, dynamic> data) async {
    await _initializeIfNeeded();
    
    final newCompanion = CompanionDto(
      id: _nextId++,
      title: data['title'] as String,
      content: data['content'] as String,
      gameDate: data['gameDate'] as String,
      homeTeam: data['homeTeam'] as String,
      awayTeam: data['awayTeam'] as String,
      stadium: data['stadium'] as String,
      maxParticipants: data['maxParticipants'] as int,
      currentParticipants: 1,
      author: UserDto(id: 1, email: 'user@example.com', nickname: 'User1'),
      participants: [],
      createdAt: DateTime.now().toIso8601String(),
    );
    
    _companions.add(newCompanion);
    
    return newCompanion;
  }
  
  @override
  Future<void> deleteCompanion(int id) async {
    await _initializeIfNeeded();
    _companions.removeWhere((c) => c.id == id);
  }
}
```

### Provider 설정 시 고려사항

| DataSource 타입 | keepAlive 설정 | 이유 |
|----------------|---------------|------|
| CRUD Mock | `@Riverpod(keepAlive: true)` | 메모리 내 데이터 유지 필요 |
| 단순 Mock | 기본값 (false) | 상태 없음, 매번 새 값 반환 |
| 실제 API | 기본값 (false) | Dio 인스턴스는 별도 관리 |
| Firebase | 기본값 (false) | Firebase 인스턴스는 별도 관리 |

---

## ✅ Provider 설정

```dart
// features/companion/data/companion_list/data_source/companion_data_source_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/providers/dio_provider.dart';
import 'companion_data_source.dart';
import 'companion_data_source_impl.dart';
import 'mock_companion_data_source.dart';

part 'companion_data_source_provider.g.dart';

// 실제 API 사용
@riverpod
CompanionDataSource companionDataSource(CompanionDataSourceRef ref) {
  final dio = ref.watch(dioProvider);
  return CompanionDataSourceImpl(dio);
}

// 또는 Mock 사용 (개발/테스트 시)
// @Riverpod(keepAlive: true)  // ⚠️ CRUD Mock은 keepAlive 필수!
// CompanionDataSource companionDataSource(CompanionDataSourceRef ref) {
//   return MockCompanionDataSource();
// }
```

---

## 🧪 테스트 가이드

```dart
// test/features/companion/data/companion_list/data_source/companion_data_source_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

void main() {
  late Dio dio;
  late DioAdapter dioAdapter;
  late CompanionDataSourceImpl dataSource;
  
  setUp(() {
    dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
    dioAdapter = DioAdapter(dio: dio);
    dataSource = CompanionDataSourceImpl(dio);
  });
  
  group('CompanionDataSource', () {
    test('fetchCompanions returns list of CompanionDto', () async {
      // Given
      dioAdapter.onGet(
        '/api/companions',
        (server) => server.reply(200, {
          'success': true,
          'data': {
            'content': [
              {
                'id': 1,
                'title': 'Test Companion',
                // ... 나머지 필드
              }
            ]
          }
        }),
      );
      
      // When
      final result = await dataSource.fetchCompanions();
      
      // Then
      expect(result, isA<List<CompanionDto>>());
      expect(result.length, 1);
      expect(result[0].title, 'Test Companion');
    });
    
    test('fetchCompanions throws exception on error', () async {
      // Given
      dioAdapter.onGet(
        '/api/companions',
        (server) => server.throws(
          500,
          DioException(
            requestOptions: RequestOptions(path: '/api/companions'),
          ),
        ),
      );
      
      // When & Then
      expect(
        () => dataSource.fetchCompanions(),
        throwsA(isA<DioException>()),
      );
    });
  });
}
```

---

## 📎 관련 문서
- **폴더 구조**: `folder.md`
- **네이밍 규칙**: `naming.md`
- **DTO 설계**: `dto.md`
- **Mapper 설계**: `mapper.md`
- **Repository 설계**: `repository.md`
- **에러 처리**: `error.md`
