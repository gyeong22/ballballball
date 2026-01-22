# 🔄 Mapper 설계 가이드

## ✅ 목적
Mapper는 DTO와 Entity 간의 데이터 변환을 전담하는 레이어로,
복잡한 변환 로직, 날짜 처리, null 처리 등을 캡슐화합니다.

---

## 🧱 설계 원칙
- **단일 책임**: DTO ↔ Entity 변환만 담당
- **독립성**: DTO와 Entity 모두를 알지만, 둘은 Mapper를 모름
- **정적 메서드**: 인스턴스 생성 없이 사용 가능
- **에러 처리**: 변환 실패 시 명확한 예외 발생

---

## ✅ 파일 구조 및 위치

```
lib/
└── features/
    └── {feature_name}/
        └── data/
            └── {sub_feature}/
                ├── {name}_dto.dart
                ├── {name}_mapper.dart      # ✨ 여기!
                └── {name}_repository_impl.dart
```

📎 전체 폴더 구조는 `folder.md` 참고

---

## ✅ 기본 Mapper 구조

### 1. 간단한 Mapper
```dart
// features/auth/data/login/login_mapper.dart
import '../../domain/login/login_entity.dart';
import 'login_dto.dart';

class LoginMapper {
  // DTO → Entity
  static LoginEntity toEntity(LoginDto dto) {
    return LoginEntity(
      id: dto.id,
      email: dto.email,
      nickname: dto.nickname,
      profileImage: dto.profileImage,
      accessToken: dto.accessToken,
      refreshToken: dto.refreshToken,
    );
  }
  
  // List 변환
  static List<LoginEntity> toEntityList(List<LoginDto> dtos) {
    return dtos.map((dto) => toEntity(dto)).toList();
  }
  
  // Entity → DTO (필요시)
  static LoginDto fromEntity(LoginEntity entity) {
    return LoginDto(
      id: entity.id,
      email: entity.email,
      nickname: entity.nickname,
      profileImage: entity.profileImage,
      accessToken: entity.accessToken,
      refreshToken: entity.refreshToken,
    );
  }
}
```

### 2. 복잡한 변환이 있는 Mapper
```dart
// features/companion/data/companion_list/companion_mapper.dart
import '../../domain/companion_list/companion_entity.dart';
import 'companion_dto.dart';
import '../user/user_mapper.dart';

class CompanionMapper {
  static CompanionEntity toEntity(CompanionDto dto) {
    return CompanionEntity(
      id: dto.id,
      title: dto.title,
      content: dto.content,
      // 날짜 변환
      gameDate: DateTime.parse(dto.gameDate),
      homeTeam: dto.homeTeam,
      awayTeam: dto.awayTeam,
      stadium: dto.stadium,
      maxParticipants: dto.maxParticipants,
      currentParticipants: dto.currentParticipants,
      // 중첩 객체 변환
      author: UserMapper.toEntity(dto.author),
      participants: UserMapper.toEntityList(dto.participants),
      // 날짜 변환
      createdAt: DateTime.parse(dto.createdAt),
    );
  }
  
  static List<CompanionEntity> toEntityList(List<CompanionDto> dtos) {
    return dtos.map((dto) => toEntity(dto)).toList();
  }
}
```

---

## ✅ 일반적인 변환 패턴

### 1. 날짜/시간 변환
```dart
class TicketMapper {
  static TicketEntity toEntity(TicketDto dto) {
    return TicketEntity(
      id: dto.id,
      // ISO 8601 String → DateTime
      gameDate: _parseDateTime(dto.gameDate),
      createdAt: _parseDateTime(dto.createdAt),
    );
  }
  
  // 에러 처리를 포함한 날짜 파싱
  static DateTime _parseDateTime(String dateStr) {
    try {
      return DateTime.parse(dateStr);
    } catch (e) {
      throw FormatException('Invalid date format: $dateStr');
    }
  }
  
  // DateTime → ISO 8601 String
  static TicketDto fromEntity(TicketEntity entity) {
    return TicketDto(
      id: entity.id,
      gameDate: entity.gameDate.toIso8601String(),
      createdAt: entity.createdAt.toIso8601String(),
    );
  }
}
```

### 2. null 처리
```dart
class UserMapper {
  static UserEntity toEntity(UserDto dto) {
    return UserEntity(
      id: dto.id,
      email: dto.email,
      nickname: dto.nickname,
      // null일 경우 기본값 제공
      profileImage: dto.profileImage ?? 'assets/images/default_profile.png',
      bio: dto.bio ?? '',
      // null일 경우 다른 필드 사용
      displayName: dto.nickname ?? dto.email.split('@')[0],
    );
  }
}
```

### 3. 문자열 파싱
```dart
class TicketMapper {
  static TicketEntity toEntity(TicketOcrDto dto) {
    return TicketEntity(
      id: dto.id,
      gameDate: DateTime.parse(dto.gameDate),
      homeTeam: dto.homeTeam,
      awayTeam: dto.awayTeam ?? '미정',
      // 좌석 정보 파싱
      seatInfo: _parseSeatInfo(dto.seatInfo),
      // 신뢰도 기반 플래그
      isReliable: dto.confidence >= 0.9,
    );
  }
  
  // "1루 210구역 15열 8번" → SeatInfo 객체
  static SeatInfo _parseSeatInfo(String seatStr) {
    // 정규식으로 파싱
    final regex = RegExp(r'(\d+)구역 (\d+)열 (\d+)번');
    final match = regex.firstMatch(seatStr);
    
    if (match == null) {
      // 파싱 실패 시 원본 문자열 반환
      return SeatInfo.raw(seatStr);
    }
    
    return SeatInfo(
      section: int.parse(match.group(1)!),
      row: int.parse(match.group(2)!),
      seat: int.parse(match.group(3)!),
      rawText: seatStr,
    );
  }
}
```

### 4. Enum 변환
```dart
enum CompanionStatus {
  recruiting,
  closed,
  completed,
}

class CompanionMapper {
  static CompanionEntity toEntity(CompanionDto dto) {
    return CompanionEntity(
      id: dto.id,
      title: dto.title,
      // Enum은 Freezed가 자동 변환
      status: dto.status,
    );
  }
}
```

### 5. 계산된 필드 추가
```dart
class CompanionMapper {
  static CompanionEntity toEntity(CompanionDto dto) {
    return CompanionEntity(
      id: dto.id,
      title: dto.title,
      maxParticipants: dto.maxParticipants,
      currentParticipants: dto.currentParticipants,
      // Entity에만 존재하는 계산된 필드
      // (DTO에는 없음, Mapper에서 생성)
    );
  }
}

// Entity에 계산된 필드
class CompanionEntity {
  final int maxParticipants;
  final int currentParticipants;
  
  // Getter로 계산
  bool get isFull => currentParticipants >= maxParticipants;
  double get fillRate => currentParticipants / maxParticipants;
}
```

---

## ✅ 복잡한 Mapper 예시

### 1. 티켓 OCR Mapper (복잡한 파싱)
```dart
// features/ticket/data/ticket_scan/ticket_mapper.dart
import '../../domain/ticket_scan/ticket_entity.dart';
import '../../domain/ticket_scan/seat_info.dart';
import 'ticket_ocr_dto.dart';

class TicketMapper {
  static TicketEntity toEntity(TicketOcrDto dto) {
    return TicketEntity(
      gameDate: _parseDateTime(dto.gameDate),
      homeTeam: _normalizeTeamName(dto.homeTeam),
      awayTeam: dto.awayTeam != null 
          ? _normalizeTeamName(dto.awayTeam!) 
          : '미정',
      seatInfo: _parseSeatInfo(dto.seatInfo),
      isReliable: _calculateReliability(dto.confidence, dto.rawText),
      rawOcrText: dto.rawText,
    );
  }
  
  // 날짜 파싱 (여러 포맷 지원)
  static DateTime _parseDateTime(String dateStr) {
    // ISO 8601
    try {
      return DateTime.parse(dateStr);
    } catch (_) {}
    
    // "2024-05-15 18:30" 형식
    try {
      final parts = dateStr.split(' ');
      final dateParts = parts[0].split('-');
      final timeParts = parts.length > 1 ? parts[1].split(':') : ['18', '30'];
      
      return DateTime(
        int.parse(dateParts[0]),
        int.parse(dateParts[1]),
        int.parse(dateParts[2]),
        int.parse(timeParts[0]),
        int.parse(timeParts[1]),
      );
    } catch (_) {}
    
    throw FormatException('Unsupported date format: $dateStr');
  }
  
  // 팀명 정규화
  static String _normalizeTeamName(String teamName) {
    final normalized = teamName.trim();
    
    // 별칭 → 정식 명칭
    const aliases = {
      '두베': '두산',
      '엘지': 'LG',
      'kt': 'KT',
      '삼베': '삼성',
    };
    
    return aliases[normalized.toLowerCase()] ?? normalized;
  }
  
  // 좌석 정보 파싱
  static SeatInfo _parseSeatInfo(String seatStr) {
    // 패턴 1: "1루 210구역 15열 8번"
    final pattern1 = RegExp(r'(\d+)구역 (\d+)열 (\d+)번');
    final match1 = pattern1.firstMatch(seatStr);
    
    if (match1 != null) {
      return SeatInfo.structured(
        section: int.parse(match1.group(1)!),
        row: int.parse(match1.group(2)!),
        seat: int.parse(match1.group(3)!),
        rawText: seatStr,
      );
    }
    
    // 패턴 2: "210-15-8"
    final pattern2 = RegExp(r'(\d+)-(\d+)-(\d+)');
    final match2 = pattern2.firstMatch(seatStr);
    
    if (match2 != null) {
      return SeatInfo.structured(
        section: int.parse(match2.group(1)!),
        row: int.parse(match2.group(2)!),
        seat: int.parse(match2.group(3)!),
        rawText: seatStr,
      );
    }
    
    // 파싱 실패 시 원본 문자열만 저장
    return SeatInfo.raw(seatStr);
  }
  
  // 신뢰도 계산
  static bool _calculateReliability(double confidence, String? rawText) {
    // OCR confidence가 90% 이상
    if (confidence < 0.9) return false;
    
    // 원본 텍스트에 필수 키워드 포함 여부
    if (rawText != null) {
      final keywords = ['좌석', '구역', '열', '번'];
      final hasKeywords = keywords.any((k) => rawText.contains(k));
      if (!hasKeywords) return false;
    }
    
    return true;
  }
  
  static List<TicketEntity> toEntityList(List<TicketOcrDto> dtos) {
    return dtos.map((dto) => toEntity(dto)).toList();
  }
}
```

### 2. 페이지네이션 Mapper
```dart
class PaginatedMapper<D, E> {
  final E Function(D) itemMapper;
  
  PaginatedMapper(this.itemMapper);
  
  PaginatedEntity<E> toEntity(PaginatedResponseDto<D> dto) {
    return PaginatedEntity<E>(
      items: dto.content.map((item) => itemMapper(item)).toList(),
      totalElements: dto.totalElements,
      totalPages: dto.totalPages,
      currentPage: dto.currentPage,
      pageSize: dto.pageSize,
      hasNext: dto.currentPage < dto.totalPages - 1,
      hasPrevious: dto.currentPage > 0,
    );
  }
}

// 사용 예시
final mapper = PaginatedMapper<CompanionDto, CompanionEntity>(
  CompanionMapper.toEntity,
);

final entity = mapper.toEntity(paginatedDto);
```

---

## ✅ Mapper 메서드 네이밍 규칙

| 메서드명 | 용도 | 시그니처 |
|---------|------|---------|
| `toEntity` | DTO → Entity (단건) | `static Entity toEntity(Dto dto)` |
| `fromEntity` | Entity → DTO (단건) | `static Dto fromEntity(Entity entity)` |
| `toEntityList` | DTO List → Entity List | `static List<Entity> toEntityList(List<Dto> dtos)` |
| `fromEntityList` | Entity List → DTO List | `static List<Dto> fromEntityList(List<Entity> entities)` |
| `_parse*` | Private 파싱 메서드 | `static Type _parseField(String value)` |
| `_normalize*` | Private 정규화 메서드 | `static String _normalizeValue(String value)` |

---

## ✅ 에러 처리

### 1. 명확한 예외 발생
```dart
class TicketMapper {
  static TicketEntity toEntity(TicketOcrDto dto) {
    // 필수 필드 검증
    if (dto.homeTeam.isEmpty) {
      throw ArgumentError('homeTeam cannot be empty');
    }
    
    // 날짜 파싱 실패 시 예외
    DateTime gameDate;
    try {
      gameDate = DateTime.parse(dto.gameDate);
    } catch (e) {
      throw FormatException(
        'Invalid gameDate format: ${dto.gameDate}',
        dto.gameDate,
      );
    }
    
    // 신뢰도 검증
    if (dto.confidence < 0.0 || dto.confidence > 1.0) {
      throw RangeError.range(
        dto.confidence,
        0.0,
        1.0,
        'confidence',
      );
    }
    
    return TicketEntity(
      gameDate: gameDate,
      homeTeam: dto.homeTeam,
      // ...
    );
  }
}
```

### 2. Try-Catch와 기본값
```dart
class UserMapper {
  static UserEntity toEntity(UserDto dto) {
    // 파싱 실패 시 기본값 사용
    DateTime? createdAt;
    try {
      createdAt = DateTime.parse(dto.createdAt);
    } catch (_) {
      createdAt = DateTime.now(); // 기본값
    }
    
    return UserEntity(
      id: dto.id,
      email: dto.email,
      createdAt: createdAt,
    );
  }
}
```

---

## ✅ 테스트 예시

```dart
// test/features/ticket/data/ticket_scan/ticket_mapper_test.dart
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TicketMapper', () {
    test('toEntity converts DTO to Entity correctly', () {
      // Given
      final dto = TicketOcrDto(
        gameDate: '2024-05-15T18:30:00',
        homeTeam: '두산',
        awayTeam: 'KIA',
        seatInfo: '1루 210구역 15열 8번',
        confidence: 0.95,
      );
      
      // When
      final entity = TicketMapper.toEntity(dto);
      
      // Then
      expect(entity.gameDate, DateTime(2024, 5, 15, 18, 30));
      expect(entity.homeTeam, '두산');
      expect(entity.awayTeam, 'KIA');
      expect(entity.seatInfo.section, 210);
      expect(entity.seatInfo.row, 15);
      expect(entity.seatInfo.seat, 8);
      expect(entity.isReliable, true);
    });
    
    test('toEntity handles null awayTeam correctly', () {
      // Given
      final dto = TicketOcrDto(
        gameDate: '2024-05-15T18:30:00',
        homeTeam: '두산',
        awayTeam: null,
        seatInfo: '210-15-8',
        confidence: 0.95,
      );
      
      // When
      final entity = TicketMapper.toEntity(dto);
      
      // Then
      expect(entity.awayTeam, '미정');
    });
    
    test('toEntity throws FormatException for invalid date', () {
      // Given
      final dto = TicketOcrDto(
        gameDate: 'invalid-date',
        homeTeam: '두산',
        seatInfo: '210-15-8',
        confidence: 0.95,
      );
      
      // When & Then
      expect(
        () => TicketMapper.toEntity(dto),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
```

---

## ✅ 주의사항

### ❌ 하지 말아야 할 것

1. **비즈니스 로직 포함**
```dart
// ❌ 피하기
class CompanionMapper {
  static CompanionEntity toEntity(CompanionDto dto) {
    final entity = CompanionEntity(/* ... */);
    
    // ❌ Mapper에서 비즈니스 로직 금지
    if (entity.isFull) {
      throw Exception('모집이 마감되었습니다');
    }
    
    return entity;
  }
}

// ✅ Repository나 UseCase에서 처리
class CompanionRepository {
  Future<void> joinCompanion(int id) async {
    final entity = await getCompanion(id);
    
    if (entity.isFull) {
      throw CompanionFullException();
    }
    
    // ...
  }
}
```

2. **API 호출**
```dart
// ❌ 피하기
class UserMapper {
  static Future<UserEntity> toEntity(UserDto dto) async {
    // ❌ Mapper에서 API 호출 금지
    final profileImage = await fetchProfileImage(dto.id);
    
    return UserEntity(
      id: dto.id,
      profileImage: profileImage,
    );
  }
}

// ✅ Repository에서 처리
class UserRepository {
  Future<UserEntity> getUser(int id) async {
    final dto = await dataSource.fetchUser(id);
    final entity = UserMapper.toEntity(dto);
    
    // 추가 데이터 로드
    if (entity.needsProfileImage) {
      final image = await dataSource.fetchProfileImage(id);
      return entity.copyWith(profileImage: image);
    }
    
    return entity;
  }
}
```

---

## ✅ 베스트 프랙티스

1. **간단한 변환은 inline으로**
```dart
static CompanionEntity toEntity(CompanionDto dto) {
  return CompanionEntity(
    id: dto.id,
    // 간단한 변환은 inline
    title: dto.title.trim(),
    gameDate: DateTime.parse(dto.gameDate),
  );
}
```

2. **복잡한 변환은 private 메서드로 분리**
```dart
static TicketEntity toEntity(TicketOcrDto dto) {
  return TicketEntity(
    seatInfo: _parseSeatInfo(dto.seatInfo),  // ✅
    // ...
  );
}

static SeatInfo _parseSeatInfo(String seatStr) {
  // 복잡한 로직
}
```

3. **재사용 가능한 유틸리티 함수**
```dart
// core/utils/date_utils.dart
class DateParsingUtils {
  static DateTime parseFlexibleDate(String dateStr) {
    // 여러 날짜 포맷 지원
  }
}

// Mapper에서 사용
class TicketMapper {
  static TicketEntity toEntity(TicketOcrDto dto) {
    return TicketEntity(
      gameDate: DateParsingUtils.parseFlexibleDate(dto.gameDate),
    );
  }
}
```

---

## 📎 관련 문서
- **폴더 구조**: `folder.md`
- **네이밍 규칙**: `naming.md`
- **DTO 설계**: `dto.md`
- **Entity 설계**: `entity.md`
- **Repository 설계**: `repository.md`
