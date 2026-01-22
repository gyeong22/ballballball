# ⚙️ UseCase 설계 가이드

## ✅ 목적
UseCase는 **특정 비즈니스 유스케이스를 실행하는 단일 책임 클래스**로,
복잡한 비즈니스 로직이나 여러 Repository를 조합하는 작업을 담당합니다.

---

## 🧱 설계 원칙
- **단일 책임**: 하나의 UseCase는 하나의 작업만 수행
- **재사용성**: 여러 화면/기능에서 같은 로직을 재사용
- **테스트 용이성**: 비즈니스 로직을 독립적으로 테스트
- **선택적 사용**: 간단한 CRUD는 Repository 직접 호출, 복잡할 때만 UseCase 사용

---

## ✅ 파일 구조 및 위치

```
lib/
└── features/
    └── {feature_name}/
        └── domain/
            └── {sub_feature}/
                ├── usecases/
                │   ├── {action}_{name}_usecase.dart
                │   └── ...
                ├── {name}_entity.dart
                └── {name}_repository.dart
```

📎 전체 폴더 구조는 `folder.md` 참고

---

## 🤔 UseCase가 필요한 경우 vs 불필요한 경우

### ✅ UseCase가 **필요한** 경우

1. **여러 Repository 조합**
```dart
// 동행 참가 + 알림 전송 + 채팅방 생성
class JoinCompanionUseCase {
  final CompanionRepository _companionRepo;
  final NotificationRepository _notificationRepo;
  final ChatRepository _chatRepo;
  
  Future<void> call(int companionId) async {
    // 1. 동행 참가
    await _companionRepo.joinCompanion(companionId);
    
    // 2. 작성자에게 알림
    await _notificationRepo.sendJoinNotification(companionId);
    
    // 3. 채팅방 생성
    await _chatRepo.createChatRoom(companionId);
  }
}
```

2. **복잡한 비즈니스 로직**
```dart
// 티켓 신뢰도 검증 로직
class ValidateTicketUseCase {
  Future<TicketValidationResult> call(TicketEntity ticket) async {
    // 복잡한 검증 로직
    if (!ticket.isReliable) {
      return TicketValidationResult.lowConfidence();
    }
    
    if (ticket.gameDate.isBefore(DateTime.now())) {
      return TicketValidationResult.expired();
    }
    
    if (!_isValidStadium(ticket.stadium)) {
      return TicketValidationResult.invalidStadium();
    }
    
    return TicketValidationResult.valid();
  }
  
  bool _isValidStadium(String stadium) {
    const validStadiums = ['잠실', '고척', '수원', ...];
    return validStadiums.contains(stadium);
  }
}
```

3. **계산/변환 로직**
```dart
// AR 좌표 계산
class CalculateArCoordinatesUseCase {
  Future<ArCoordinates> call({
    required GpsLocation userLocation,
    required GpsLocation destination,
  }) async {
    // 복잡한 좌표 변환 로직
    final distance = _calculateDistance(userLocation, destination);
    final bearing = _calculateBearing(userLocation, destination);
    
    return ArCoordinates(
      x: _convertToArX(bearing),
      y: _convertToArY(distance),
      z: 0,
    );
  }
}
```

### ❌ UseCase가 **불필요한** 경우

간단한 CRUD는 **Provider에서 Repository 직접 호출**

```dart
// ❌ 불필요한 UseCase
class GetCompanionListUseCase {
  final CompanionRepository _repository;
  
  Future<List<CompanionEntity>> call() async {
    return await _repository.getCompanions();
  }
}

// ✅ Provider에서 직접 호출
@riverpod
class CompanionListNotifier extends _$CompanionListNotifier {
  @override
  CompanionListState build() {
    loadCompanions();
    return const CompanionListState.initial();
  }
  
  Future<void> loadCompanions() async {
    state = const CompanionListState.loading();
    try {
      // Repository 직접 호출 ✅
      final companions = await ref
          .read(companionRepositoryProvider)
          .getCompanions();
      
      state = CompanionListState.loaded(companions);
    } catch (e) {
      state = CompanionListState.error(e.toString());
    }
  }
}
```

---

## ✅ UseCase 기본 구조

### 1. 간단한 UseCase
```dart
// features/companion/domain/companion_detail/usecases/join_companion_usecase.dart
import '../companion_entity.dart';
import '../companion_repository.dart';

class JoinCompanionUseCase {
  final CompanionRepository _repository;
  
  JoinCompanionUseCase(this._repository);
  
  // call 메서드로 실행
  Future<CompanionEntity> call(int companionId) async {
    // 1. 동행 정보 조회
    final companion = await _repository.getCompanionById(companionId);
    
    // 2. 비즈니스 로직 검증
    if (companion.isFull) {
      throw CompanionFullException('모집이 마감되었습니다');
    }
    
    if (!companion.isUpcoming) {
      throw CompanionExpiredException('이미 종료된 경기입니다');
    }
    
    // 3. 참가 처리
    return await _repository.joinCompanion(companionId);
  }
}
```

### 2. 여러 Repository를 사용하는 UseCase
```dart
// features/companion/domain/companion_create/usecases/create_companion_with_notification_usecase.dart
import '../companion_entity.dart';
import '../companion_repository.dart';
import '../../notification/notification_repository.dart';
import '../../user/user_repository.dart';

class CreateCompanionWithNotificationUseCase {
  final CompanionRepository _companionRepository;
  final NotificationRepository _notificationRepository;
  final UserRepository _userRepository;
  
  CreateCompanionWithNotificationUseCase(
    this._companionRepository,
    this._notificationRepository,
    this._userRepository,
  );
  
  Future<CompanionEntity> call(CreateCompanionParams params) async {
    // 1. 사용자 확인
    final user = await _userRepository.getCurrentUser();
    if (user == null) {
      throw UnauthorizedException();
    }
    
    // 2. 동행 모집글 생성
    final companion = await _companionRepository.createCompanion(
      title: params.title,
      content: params.content,
      gameDate: params.gameDate,
      maxParticipants: params.maxParticipants,
    );
    
    // 3. 같은 팀 팬들에게 알림 전송
    await _notificationRepository.notifyTeamFans(
      teamName: params.homeTeam,
      message: '새로운 동행 모집: ${params.title}',
      companionId: companion.id,
    );
    
    return companion;
  }
}

// Parameters 클래스
class CreateCompanionParams {
  final String title;
  final String content;
  final DateTime gameDate;
  final String homeTeam;
  final String awayTeam;
  final int maxParticipants;
  
  CreateCompanionParams({
    required this.title,
    required this.content,
    required this.gameDate,
    required this.homeTeam,
    required this.awayTeam,
    required this.maxParticipants,
  });
}
```

### 3. Result 패턴을 사용하는 UseCase
```dart
// features/ticket/domain/ticket_scan/usecases/process_ticket_ocr_usecase.dart
import 'package:dartz/dartz.dart';
import '../ticket_entity.dart';
import '../ticket_repository.dart';

class ProcessTicketOcrUseCase {
  final TicketRepository _repository;
  
  ProcessTicketOcrUseCase(this._repository);
  
  Future<Either<TicketOcrFailure, TicketEntity>> call(
    Uint8List imageData,
  ) async {
    try {
      // 1. OCR 처리
      final ticket = await _repository.scanTicket(imageData);
      
      // 2. 신뢰도 검증
      if (!ticket.isReliable) {
        return Left(TicketOcrFailure.lowConfidence(
          '인식 정확도가 낮습니다. 다시 촬영해주세요.',
        ));
      }
      
      // 3. 필수 정보 검증
      if (ticket.gameDate.isBefore(DateTime.now())) {
        return Left(TicketOcrFailure.expiredTicket(
          '이미 지난 경기의 티켓입니다.',
        ));
      }
      
      return Right(ticket);
      
    } catch (e) {
      return Left(TicketOcrFailure.processingError(
        'OCR 처리 중 오류가 발생했습니다.',
      ));
    }
  }
}

// Failure 클래스
abstract class TicketOcrFailure {
  final String message;
  
  TicketOcrFailure(this.message);
  
  factory TicketOcrFailure.lowConfidence(String message) = 
      _LowConfidenceFailure;
  factory TicketOcrFailure.expiredTicket(String message) = 
      _ExpiredTicketFailure;
  factory TicketOcrFailure.processingError(String message) = 
      _ProcessingErrorFailure;
}

class _LowConfidenceFailure extends TicketOcrFailure {
  _LowConfidenceFailure(super.message);
}

class _ExpiredTicketFailure extends TicketOcrFailure {
  _ExpiredTicketFailure(super.message);
}

class _ProcessingErrorFailure extends TicketOcrFailure {
  _ProcessingErrorFailure(super.message);
}
```

---

## ✅ 네이밍 규칙

| 작업 | UseCase 네이밍 패턴 | 예시 |
|-----|-------------------|------|
| 조회 | `Get{Name}UseCase` | `GetCompanionListUseCase` |
| 생성 | `Create{Name}UseCase` | `CreateCompanionUseCase` |
| 수정 | `Update{Name}UseCase` | `UpdateProfileUseCase` |
| 삭제 | `Delete{Name}UseCase` | `DeleteCompanionUseCase` |
| 검증 | `Validate{Name}UseCase` | `ValidateTicketUseCase` |
| 계산 | `Calculate{Name}UseCase` | `CalculateArCoordinatesUseCase` |
| 처리 | `Process{Name}UseCase` | `ProcessTicketOcrUseCase` |
| 복합 작업 | `{Action}{Name}UseCase` | `JoinCompanionUseCase` |

📎 네이밍 규칙 상세는 `naming.md` 참고

---

## ✅ Provider 설정

```dart
// features/companion/domain/companion_detail/usecases/join_companion_usecase_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/companion_detail/companion_repository_provider.dart';
import 'join_companion_usecase.dart';

part 'join_companion_usecase_provider.g.dart';

@riverpod
JoinCompanionUseCase joinCompanionUseCase(JoinCompanionUseCaseRef ref) {
  final repository = ref.watch(companionRepositoryProvider);
  return JoinCompanionUseCase(repository);
}
```

---

## ✅ Provider에서 UseCase 사용

```dart
// features/companion/presentation/companion_detail/companion_detail_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/companion_detail/usecases/join_companion_usecase.dart';
import 'companion_detail_state.dart';

part 'companion_detail_provider.g.dart';

@riverpod
class CompanionDetailNotifier extends _$CompanionDetailNotifier {
  @override
  CompanionDetailState build(int companionId) {
    loadCompanion();
    return const CompanionDetailState.initial();
  }
  
  Future<void> joinCompanion() async {
    state = const CompanionDetailState.loading();
    
    try {
      // UseCase 호출 ✅
      final usecase = ref.read(joinCompanionUseCaseProvider);
      final companion = await usecase(companionId);
      
      state = CompanionDetailState.joined(companion);
    } on CompanionFullException catch (e) {
      state = CompanionDetailState.error(e.message);
    } on CompanionExpiredException catch (e) {
      state = CompanionDetailState.error(e.message);
    } catch (e) {
      state = CompanionDetailState.error('참가 중 오류가 발생했습니다');
    }
  }
}
```

---

## ✅ 실전 예시

### 1. AR 좌표 계산 UseCase
```dart
// features/ar_navigation/domain/ar_navigation/usecases/calculate_ar_coordinates_usecase.dart
import 'dart:math';
import '../models/gps_location.dart';
import '../models/ar_coordinates.dart';

class CalculateArCoordinatesUseCase {
  // call 메서드
  ArCoordinates call({
    required GpsLocation userLocation,
    required GpsLocation destination,
  }) {
    final distance = _calculateDistance(userLocation, destination);
    final bearing = _calculateBearing(userLocation, destination);
    
    // GPS 좌표 → AR 좌표 변환
    return ArCoordinates(
      x: sin(bearing) * distance,
      y: 1.5, // 사용자 눈높이
      z: cos(bearing) * distance,
      distance: distance,
      bearing: bearing,
    );
  }
  
  // Haversine formula로 거리 계산
  double _calculateDistance(GpsLocation from, GpsLocation to) {
    const R = 6371000; // 지구 반지름 (미터)
    
    final lat1 = from.latitude * pi / 180;
    final lat2 = to.latitude * pi / 180;
    final dLat = (to.latitude - from.latitude) * pi / 180;
    final dLon = (to.longitude - from.longitude) * pi / 180;
    
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(lat1) * cos(lat2) * sin(dLon / 2) * sin(dLon / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    
    return R * c;
  }
  
  // 방위각 계산
  double _calculateBearing(GpsLocation from, GpsLocation to) {
    final lat1 = from.latitude * pi / 180;
    final lat2 = to.latitude * pi / 180;
    final dLon = (to.longitude - from.longitude) * pi / 180;
    
    final y = sin(dLon) * cos(lat2);
    final x = cos(lat1) * sin(lat2) -
        sin(lat1) * cos(lat2) * cos(dLon);
    
    return atan2(y, x);
  }
}
```

### 2. 티켓 검증 UseCase
```dart
// features/ticket/domain/ticket_scan/usecases/validate_ticket_usecase.dart
import '../ticket_entity.dart';

class ValidateTicketUseCase {
  ValidationResult call(TicketEntity ticket) {
    final errors = <String>[];
    
    // 1. 신뢰도 검증
    if (!ticket.isReliable) {
      errors.add('OCR 인식 정확도가 낮습니다');
    }
    
    // 2. 날짜 검증
    if (ticket.gameDate.isBefore(DateTime.now())) {
      errors.add('이미 지난 경기의 티켓입니다');
    }
    
    // 3. 경기장 검증
    if (!_isValidStadium(ticket.stadium)) {
      errors.add('유효하지 않은 경기장입니다');
    }
    
    // 4. 좌석 정보 검증
    if (!ticket.seatInfo.isValid) {
      errors.add('좌석 정보가 올바르지 않습니다');
    }
    
    return ValidationResult(
      isValid: errors.isEmpty,
      errors: errors,
    );
  }
  
  bool _isValidStadium(String stadium) {
    const validStadiums = [
      '잠실야구장',
      '고척스카이돔',
      '수원KT위즈파크',
      '대구삼성라이온즈파크',
      '광주-기아챔피언스필드',
      '인천SSG랜더스필드',
      '대전한화생명이글스파크',
      '창원NC파크',
      '사직야구장',
      '울산문수야구장',
    ];
    
    return validStadiums.any((valid) => 
      stadium.contains(valid) || valid.contains(stadium)
    );
  }
}

class ValidationResult {
  final bool isValid;
  final List<String> errors;
  
  ValidationResult({
    required this.isValid,
    required this.errors,
  });
  
  String get errorMessage => errors.join('\n');
}
```

---

## ✅ 테스트 예시

```dart
// test/features/companion/domain/usecases/join_companion_usecase_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';

@GenerateMocks([CompanionRepository])
void main() {
  late JoinCompanionUseCase usecase;
  late MockCompanionRepository mockRepository;
  
  setUp(() {
    mockRepository = MockCompanionRepository();
    usecase = JoinCompanionUseCase(mockRepository);
  });
  
  group('JoinCompanionUseCase', () {
    test('성공적으로 동행에 참가', () async {
      // Given
      final companion = CompanionEntity(
        id: 1,
        title: 'Test',
        maxParticipants: 4,
        currentParticipants: 2,
        gameDate: DateTime.now().add(Duration(days: 1)),
      );
      
      when(mockRepository.getCompanionById(1))
          .thenAnswer((_) async => companion);
      when(mockRepository.joinCompanion(1))
          .thenAnswer((_) async => companion);
      
      // When
      final result = await usecase(1);
      
      // Then
      expect(result, companion);
      verify(mockRepository.getCompanionById(1)).called(1);
      verify(mockRepository.joinCompanion(1)).called(1);
    });
    
    test('모집 마감 시 예외 발생', () async {
      // Given
      final companion = CompanionEntity(
        id: 1,
        title: 'Test',
        maxParticipants: 4,
        currentParticipants: 4, // 마감
        gameDate: DateTime.now().add(Duration(days: 1)),
      );
      
      when(mockRepository.getCompanionById(1))
          .thenAnswer((_) async => companion);
      
      // When & Then
      expect(
        () => usecase(1),
        throwsA(isA<CompanionFullException>()),
      );
      
      verify(mockRepository.getCompanionById(1)).called(1);
      verifyNever(mockRepository.joinCompanion(1));
    });
  });
}
```

---

## ✅ 주의사항

### ❌ 하지 말아야 할 것

1. **UI 로직 포함**
```dart
// ❌ 피하기
class CreateCompanionUseCase {
  Future<void> call(CreateCompanionParams params) async {
    // ❌ UseCase에서 UI 로직 금지
    showDialog('생성 중...');
    
    final companion = await _repository.createCompanion(params);
    
    // ❌ Navigation도 금지
    Navigator.push(...);
  }
}

// ✅ Provider에서 처리
@riverpod
class CompanionCreateNotifier extends _$CompanionCreateNotifier {
  Future<void> createCompanion() async {
    // UI 로직은 여기서
    final companion = await ref.read(createCompanionUseCaseProvider)(params);
    
    // Navigation
    ref.read(routerProvider).push('/companion/${companion.id}');
  }
}
```

2. **너무 단순한 로직을 UseCase로**
```dart
// ❌ 불필요
class GetCompanionByIdUseCase {
  Future<CompanionEntity> call(int id) async {
    return await _repository.getCompanionById(id);
  }
}

// ✅ Provider에서 직접 호출
final companion = await ref.read(companionRepositoryProvider).getCompanionById(id);
```

---

## 📊 UseCase 판단 기준 요약

| 상황 | UseCase 필요? | 이유 |
|-----|-------------|------|
| 단순 CRUD | ❌ | Provider에서 Repository 직접 호출 |
| 여러 Repository 조합 | ✅ | 복잡한 로직 캡슐화 |
| 복잡한 비즈니스 로직 | ✅ | 재사용성, 테스트 용이성 |
| 계산/변환 로직 | ✅ | 순수 함수로 독립 테스트 |
| 단순 조회 + 검증 | ❌ | Repository에서 처리 가능 |
| 여러 단계의 작업 | ✅ | 트랜잭션, 순서 보장 |

---

## 📎 관련 문서
- **폴더 구조**: `folder.md`
- **네이밍 규칙**: `naming.md`
- **Entity 설계**: `entity.md`
- **Repository 설계**: `repository.md`
- **Provider 설계**: `provider.md`
- **에러 처리**: `error.md`
