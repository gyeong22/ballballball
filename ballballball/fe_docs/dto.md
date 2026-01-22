# 📦 DTO 설계 가이드

## ✅ 목적
DTO(Data Transfer Object)는 API 응답/요청 데이터를 표현하는 객체로,
네트워크 레이어와 도메인 레이어 사이의 데이터 전송을 담당합니다.

---

## 🧱 설계 원칙
- **API 구조 일치**: JSON 구조와 정확히 일치해야 함
- **직렬화/역직렬화**: `fromJson`, `toJson` 자동 생성
- **불변성**: Freezed를 사용하여 immutable 객체로 구현
- **Entity와 분리**: DTO는 Entity를 알지 못함 (Mapper가 변환)

---

## ✅ 파일 구조 및 위치

```
lib/
└── features/
    └── {feature_name}/
        └── data/
            └── {sub_feature}/
                ├── {name}_dto.dart           # DTO 정의
                ├── {name}_dto.freezed.dart   # Freezed 생성 파일
                └── {name}_dto.g.dart         # JSON 직렬화 생성 파일
```

📎 전체 폴더 구조는 `folder.md` 참고

---

## ✅ 기본 DTO 구조 (Freezed)

### 1. 간단한 DTO
```dart
// features/auth/data/login/login_dto.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_dto.freezed.dart';
part 'login_dto.g.dart';

@freezed
class LoginDto with _$LoginDto {
  const factory LoginDto({
    required int id,
    required String email,
    required String nickname,
    String? profileImage,
    required String accessToken,
    required String refreshToken,
  }) = _LoginDto;

  factory LoginDto.fromJson(Map<String, dynamic> json) =>
      _$LoginDtoFromJson(json);
}
```

### 2. 중첩된 객체가 있는 DTO
```dart
// features/companion/data/companion_list/companion_dto.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'user_dto.dart';

part 'companion_dto.freezed.dart';
part 'companion_dto.g.dart';

@freezed
class CompanionDto with _$CompanionDto {
  const factory CompanionDto({
    required int id,
    required String title,
    required String content,
    required String gameDate,        // ISO 8601 String
    required String homeTeam,
    required String awayTeam,
    required String stadium,
    required int maxParticipants,
    required int currentParticipants,
    required UserDto author,         // 중첩 객체
    required List<UserDto> participants,  // 중첩 리스트
    required String createdAt,
  }) = _CompanionDto;

  factory CompanionDto.fromJson(Map<String, dynamic> json) =>
      _$CompanionDtoFromJson(json);
}
```

### 3. 페이지네이션 응답 DTO
```dart
// shared/models/paginated_response_dto.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'paginated_response_dto.freezed.dart';
part 'paginated_response_dto.g.dart';

@Freezed(genericArgumentFactories: true)
class PaginatedResponseDto<T> with _$PaginatedResponseDto<T> {
  const factory PaginatedResponseDto({
    required List<T> content,
    required int totalElements,
    required int totalPages,
    required int currentPage,
    required int pageSize,
  }) = _PaginatedResponseDto<T>;

  factory PaginatedResponseDto.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) =>
      _$PaginatedResponseDtoFromJson(json, fromJsonT);
}

// 사용 예시
final response = PaginatedResponseDto<CompanionDto>.fromJson(
  json,
  (json) => CompanionDto.fromJson(json as Map<String, dynamic>),
);
```

---

## ✅ JSON 키 매핑

### 1. 기본 매핑 (키가 일치하는 경우)
```dart
@freezed
class UserDto with _$UserDto {
  const factory UserDto({
    required int id,           // JSON: "id"
    required String email,     // JSON: "email"
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);
}
```

### 2. 다른 키 매핑 (JsonKey 사용)
```dart
@freezed
class UserDto with _$UserDto {
  const factory UserDto({
    required int id,
    required String email,
    @JsonKey(name: 'user_name') required String userName,     // JSON: "user_name"
    @JsonKey(name: 'profile_image_url') String? profileImage, // JSON: "profile_image_url"
    @JsonKey(name: 'created_at') required String createdAt,   // JSON: "created_at"
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);
}
```

### 3. 기본값 설정
```dart
@freezed
class CompanionDto with _$CompanionDto {
  const factory CompanionDto({
    required int id,
    required String title,
    @Default(0) int currentParticipants,          // 기본값 0
    @Default('미정') String stadium,               // 기본값 '미정'
    @Default([]) List<UserDto> participants,     // 기본값 빈 리스트
  }) = _CompanionDto;

  factory CompanionDto.fromJson(Map<String, dynamic> json) =>
      _$CompanionDtoFromJson(json);
}
```

---

## ✅ nullable 처리

### 1. Nullable 필드
```dart
@freezed
class UserDto with _$UserDto {
  const factory UserDto({
    required int id,
    required String email,
    String? profileImage,       // nullable
    String? bio,                // nullable
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);
}
```

### 2. Null 안전성 처리
```dart
// ❌ 피하기 - Entity에서 null 처리
class UserEntity {
  final String profileImage;
  
  UserEntity({String? profileImage}) 
    : profileImage = profileImage ?? 'default.png';  // DTO에서 해야 할 일
}

// ✅ 올바름 - Mapper에서 null 처리
class UserMapper {
  static UserEntity toEntity(UserDto dto) {
    return UserEntity(
      profileImage: dto.profileImage ?? 'default.png',
    );
  }
}
```

---

## ✅ 복잡한 DTO 패턴

### 1. Union Type (여러 응답 형태)
```dart
// API가 성공/실패에 따라 다른 구조를 반환하는 경우
@freezed
class ApiResponseDto<T> with _$ApiResponseDto<T> {
  const factory ApiResponseDto.success({
    required T data,
    required String message,
  }) = Success<T>;

  const factory ApiResponseDto.error({
    required String errorCode,
    required String errorMessage,
  }) = Error<T>;

  factory ApiResponseDto.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) {
    if (json['success'] == true) {
      return ApiResponseDto.success(
        data: fromJsonT(json['data']),
        message: json['message'] as String,
      );
    } else {
      return ApiResponseDto.error(
        errorCode: json['error']['code'] as String,
        errorMessage: json['error']['message'] as String,
      );
    }
  }
}
```

### 2. Enum 매핑
```dart
enum CompanionStatus {
  @JsonValue('recruiting')
  recruiting,
  @JsonValue('closed')
  closed,
  @JsonValue('completed')
  completed,
}

@freezed
class CompanionDto with _$CompanionDto {
  const factory CompanionDto({
    required int id,
    required String title,
    required CompanionStatus status,  // Enum 사용
  }) = _CompanionDto;

  factory CompanionDto.fromJson(Map<String, dynamic> json) =>
      _$CompanionDtoFromJson(json);
}
```

### 3. DateTime 직렬화
```dart
@freezed
class TicketDto with _$TicketDto {
  const factory TicketDto({
    required int id,
    // String으로 받아서 Mapper에서 DateTime으로 변환
    required String gameDate,      // "2024-05-15T18:30:00Z"
    required String createdAt,     // "2024-05-01T10:00:00Z"
  }) = _TicketDto;

  factory TicketDto.fromJson(Map<String, dynamic> json) =>
      _$TicketDtoFromJson(json);
}

// Mapper에서 변환
class TicketMapper {
  static TicketEntity toEntity(TicketDto dto) {
    return TicketEntity(
      id: dto.id,
      gameDate: DateTime.parse(dto.gameDate),
      createdAt: DateTime.parse(dto.createdAt),
    );
  }
}
```

---

## ✅ 코드 생성

### 1. 초기 생성
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 2. Watch 모드 (자동 재생성)
```bash
flutter pub run build_runner watch --delete-conflicting-outputs
```

### 3. 특정 파일만 생성
```bash
flutter pub run build_runner build --delete-conflicting-outputs lib/features/auth/data/login/login_dto.dart
```

---

## ✅ DTO vs Entity 비교

| 항목 | DTO | Entity |
|-----|-----|--------|
| **위치** | `data/` 레이어 | `domain/` 레이어 |
| **목적** | API 데이터 전송 | 비즈니스 로직 |
| **타입** | String (날짜 등) | DateTime |
| **nullable** | API 응답에 따라 | 비즈니스 로직에 따라 |
| **직렬화** | `fromJson`, `toJson` 필요 | 불필요 |
| **의존성** | API 구조에 의존 | 독립적 |

### 예시 비교
```dart
// DTO (API 응답 구조)
@freezed
class CompanionDto with _$CompanionDto {
  const factory CompanionDto({
    required int id,
    required String title,
    required String gameDate,        // String (ISO 8601)
    String? awayTeam,                // nullable
    required int maxParticipants,
    required int currentParticipants,
  }) = _CompanionDto;
}

// Entity (비즈니스 로직)
class CompanionEntity {
  final int id;
  final String title;
  final DateTime gameDate;           // DateTime으로 변환
  final String awayTeam;             // non-null (기본값 '미정')
  final int maxParticipants;
  final int currentParticipants;
  final bool isFull;                 // 계산된 필드
  
  CompanionEntity({
    required this.id,
    required this.title,
    required this.gameDate,
    required this.awayTeam,
    required this.maxParticipants,
    required this.currentParticipants,
  }) : isFull = currentParticipants >= maxParticipants;
}
```

---

## ✅ 실전 예시

### 1. 티켓 OCR DTO (복잡한 변환)
```dart
// features/ticket/data/ticket_scan/ticket_ocr_dto.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ticket_ocr_dto.freezed.dart';
part 'ticket_ocr_dto.g.dart';

@freezed
class TicketOcrDto with _$TicketOcrDto {
  const factory TicketOcrDto({
    required String gameDate,        // "2024-05-15T18:30:00"
    required String homeTeam,
    String? awayTeam,
    required String seatInfo,        // "1루 210구역 15열 8번"
    required double confidence,      // 0.0 ~ 1.0
    String? rawText,                 // OCR 원본 텍스트
  }) = _TicketOcrDto;

  factory TicketOcrDto.fromJson(Map<String, dynamic> json) =>
      _$TicketOcrDtoFromJson(json);
}
```

### 2. 채팅 메시지 DTO
```dart
// features/chat/data/message/chat_message_dto.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_message_dto.freezed.dart';
part 'chat_message_dto.g.dart';

enum MessageType {
  @JsonValue('text')
  text,
  @JsonValue('image')
  image,
  @JsonValue('system')
  system,
}

@freezed
class ChatMessageDto with _$ChatMessageDto {
  const factory ChatMessageDto({
    required int id,
    required int chatRoomId,
    required int senderId,
    required String senderNickname,
    String? senderProfileImage,
    required String message,
    required MessageType messageType,
    String? imageUrl,
    required bool isRead,
    required String createdAt,
  }) = _ChatMessageDto;

  factory ChatMessageDto.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageDtoFromJson(json);
}
```

---

## ✅ 주의사항

### ❌ DTO에서 하지 말아야 할 것

1. **비즈니스 로직 포함**
```dart
// ❌ 피하기
@freezed
class CompanionDto with _$CompanionDto {
  const factory CompanionDto({
    required int maxParticipants,
    required int currentParticipants,
  }) = _CompanionDto;
  
  // ❌ DTO에 비즈니스 로직 금지
  bool get isFull => currentParticipants >= maxParticipants;
}

// ✅ Entity에서 처리
class CompanionEntity {
  final int maxParticipants;
  final int currentParticipants;
  
  bool get isFull => currentParticipants >= maxParticipants;
}
```

2. **Entity로의 직접 변환**
```dart
// ❌ 피하기
@freezed
class CompanionDto with _$CompanionDto {
  const factory CompanionDto({
    required int id,
    required String gameDate,
  }) = _CompanionDto;
  
  // ❌ DTO가 Entity를 알면 안 됨
  CompanionEntity toEntity() {
    return CompanionEntity(
      id: id,
      gameDate: DateTime.parse(gameDate),
    );
  }
}

// ✅ Mapper에서 처리
class CompanionMapper {
  static CompanionEntity toEntity(CompanionDto dto) {
    return CompanionEntity(
      id: dto.id,
      gameDate: DateTime.parse(dto.gameDate),
    );
  }
}
```

---

## ✅ 디버깅 팁

### 1. JSON 직렬화 오류
```dart
// 오류: type 'String' is not a subtype of type 'int'

// 해결: JsonKey로 타입 변환
@freezed
class UserDto with _$UserDto {
  const factory UserDto({
    required int id,
    @JsonKey(fromJson: _stringToInt) required int age,
  }) = _UserDto;
  
  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);
}

int _stringToInt(dynamic value) {
  if (value is int) return value;
  if (value is String) return int.parse(value);
  throw ArgumentError('Cannot convert $value to int');
}
```

### 2. null safety 오류
```dart
// 오류: A value of type 'Null' can't be assigned to a parameter of type 'String'

// 해결: nullable로 변경하거나 기본값 설정
@freezed
class UserDto with _$UserDto {
  const factory UserDto({
    required int id,
    String? nickname,                    // nullable
    @Default('') String bio,             // 기본값
  }) = _UserDto;
}
```

---

## 📎 관련 문서
- **폴더 구조**: `folder.md`
- **네이밍 규칙**: `naming.md`
- **Mapper 설계**: `mapper.md`
- **DataSource 설계**: `data_source.md`
- **에러 처리**: `error.md`
