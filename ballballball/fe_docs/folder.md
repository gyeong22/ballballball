# 📁 폴더 구조 가이드

## ✅ 목적
Feature-First 구조를 기반으로 각 기능별로 Clean Architecture의 레이어를 구성하여
확장 가능하고 유지보수가 용이한 프로젝트 구조를 제공합니다.

---

## 🧱 설계 원칙
- **기능별 독립성**: 각 Feature는 독립적으로 개발/테스트 가능
- **레이어 분리**: Data, Domain, Presentation 레이어 명확히 구분
- **단방향 의존성**: 상위 레이어(Presentation) → 하위 레이어(Domain → Data)로만 의존
- **Mapper 분리**: DTO와 Entity 변환은 Mapper가 전담

---

## ✅ 전체 폴더 구조

```
lib/
├── core/                           # 공통 기능
│   ├── constants/                  # 상수 정의
│   │   ├── api_constants.dart      # API URL, endpoint, timeout 등
│   │   └── app_constants.dart      # 앱 전역 상수 (버전, 설정값 등)
│   ├── theme/                      # 테마 관련
│   │   ├── app_fonts.dart          # 폰트 스타일
│   │   ├── app_colors.dart         # 색상 정의
│   │   └── app_theme.dart          # ThemeData 통합
│   ├── utils/                      # 유틸리티 함수
│   │   ├── date_utils.dart
│   │   ├── validator_utils.dart
│   │   └── format_utils.dart
│   ├── theme/                      # 테마 설정
│   │   ├── app_theme.dart
│   │   └── text_styles.dart
│   ├── network/                    # 네트워크 설정
│   │   ├── dio_client.dart         # Dio 인스턴스
│   │   ├── interceptors/
│   │   │   ├── auth_interceptor.dart
│   │   │   └── logging_interceptor.dart
│   │   └── api_endpoints.dart
│   ├── providers/                  # 공통 Providers
│   │   ├── dio_provider.dart
│   │   └── storage_provider.dart
│   └── errors/                     # 에러 정의
│       ├── exceptions.dart
│       └── failures.dart
│
├── features/                       # 기능별 폴더
│   ├── auth/                       # 인증 기능
│   │   ├── data/
│   │   │   ├── login/
│   │   │   │   ├── data_source/
│   │   │   │   │   ├── login_data_source.dart
│   │   │   │   │   ├── login_data_source_impl.dart
│   │   │   │   │   └── mock_login_data_source.dart
│   │   │   │   ├── login_dto.dart
│   │   │   │   ├── login_dto.freezed.dart
│   │   │   │   ├── login_dto.g.dart
│   │   │   │   ├── login_mapper.dart
│   │   │   │   └── login_repository_impl.dart
│   │   │   └── registration/
│   │   │       ├── data_source/
│   │   │       ├── registration_dto.dart
│   │   │       ├── registration_mapper.dart
│   │   │       └── registration_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── login/
│   │   │   │   ├── login_entity.dart
│   │   │   │   └── login_repository.dart
│   │   │   └── registration/
│   │   │       ├── registration_entity.dart
│   │   │       └── registration_repository.dart
│   │   └── presentation/
│   │       ├── login/
│   │       │   ├── login_screen.dart
│   │       │   ├── login_state.dart
│   │       │   ├── login_state.freezed.dart
│   │       │   ├── login_provider.dart
│   │       │   ├── login_provider.g.dart
│   │       │   └── widgets/
│   │       │       ├── login_form.dart
│   │       │       └── social_login_buttons.dart
│   │       └── registration/
│   │           ├── registration_screen.dart
│   │           ├── registration_state.dart
│   │           ├── registration_provider.dart
│   │           └── widgets/
│   │
│   ├── companion/                  # 동행 모집
│   │   ├── data/
│   │   │   ├── companion_list/
│   │   │   │   ├── data_source/
│   │   │   │   ├── companion_dto.dart
│   │   │   │   ├── companion_mapper.dart
│   │   │   │   └── companion_repository_impl.dart
│   │   │   ├── companion_detail/
│   │   │   └── companion_create/
│   │   ├── domain/
│   │   │   ├── companion_list/
│   │   │   ├── companion_detail/
│   │   │   └── companion_create/
│   │   └── presentation/
│   │       ├── companion_list/
│   │       ├── companion_detail/
│   │       └── companion_create/
│   │
│   ├── ticket/                     # 티켓 스캔
│   │   ├── data/
│   │   │   ├── ticket_scan/
│   │   │   │   ├── data_source/
│   │   │   │   ├── ticket_ocr_dto.dart
│   │   │   │   ├── ticket_mapper.dart       # 복잡한 변환 로직
│   │   │   │   └── ticket_repository_impl.dart
│   │   │   └── ticket_list/
│   │   ├── domain/
│   │   │   ├── ticket_scan/
│   │   │   └── ticket_list/
│   │   └── presentation/
│   │       ├── ticket_scan/
│   │       └── ticket_list/
│   │
│   ├── ar_navigation/              # AR 길찾기
│   │   ├── data/
│   │   │   └── ar_navigation/
│   │   ├── domain/
│   │   │   └── ar_navigation/
│   │   └── presentation/
│   │       └── ar_navigation/
│   │
│   ├── community/                  # 커뮤니티
│   │   ├── data/
│   │   │   ├── post_list/
│   │   │   ├── post_detail/
│   │   │   └── post_create/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   └── profile/                    # 프로필
│       ├── data/
│       │   ├── profile/
│       │   └── edit_profile/
│       ├── domain/
│       └── presentation/
│
└── shared/                         # 공유 컴포넌트
    ├── widgets/                    # 공통 위젯
    │   ├── app_bar/
    │   │   └── custom_app_bar.dart
    │   ├── buttons/
    │   │   ├── primary_button.dart
    │   │   └── text_button.dart
    │   ├── inputs/
    │   │   ├── custom_text_field.dart
    │   │   └── search_bar.dart
    │   ├── loading/
    │   │   └── loading_indicator.dart
    │   └── error/
    │       └── error_widget.dart
    └── models/                     # 공통 모델
        ├── user_model.dart
        └── pagination_model.dart
```

---

## ✅ 각 레이어별 파일 구성

### Data Layer (`data/`)
```
{feature_name}/data/{sub_feature}/
├── data_source/
│   ├── {name}_data_source.dart           # 인터페이스
│   ├── {name}_data_source_impl.dart      # API 구현
│   ├── {name}_firebase_data_source.dart  # Firebase 구현 (선택)
│   └── mock_{name}_data_source.dart      # Mock 구현
├── {name}_dto.dart                       # DTO 정의
├── {name}_dto.freezed.dart               # Freezed 생성 파일
├── {name}_dto.g.dart                     # JSON 직렬화 생성 파일
├── {name}_mapper.dart                    # DTO ↔ Entity 변환
└── {name}_repository_impl.dart           # Repository 구현
```

### Domain Layer (`domain/`)
```
{feature_name}/domain/{sub_feature}/
├── {name}_entity.dart                    # Entity 정의
└── {name}_repository.dart                # Repository 인터페이스
```

### Presentation Layer (`presentation/`)
```
{feature_name}/presentation/{sub_feature}/
├── {name}_screen.dart                    # 화면
├── {name}_state.dart                     # State 정의 (Freezed)
├── {name}_state.freezed.dart             # Freezed 생성 파일
├── {name}_provider.dart                  # Provider (Riverpod)
├── {name}_provider.g.dart                # Riverpod 생성 파일
└── widgets/                              # 화면별 위젯
    ├── {widget_name}_widget.dart
    └── ...
```

---

## ✅ 파일 네이밍 규칙

### 일반 규칙
- **모든 파일명**: `snake_case` 사용
- **클래스명**: `PascalCase` 사용
- **변수/함수명**: `camelCase` 사용

### 파일명 패턴
| 타입 | 패턴 | 예시 |
|------|------|------|
| Screen | `{name}_screen.dart` | `login_screen.dart` |
| State | `{name}_state.dart` | `login_state.dart` |
| Provider | `{name}_provider.dart` | `login_provider.dart` |
| Entity | `{name}_entity.dart` | `user_entity.dart` |
| DTO | `{name}_dto.dart` | `login_dto.dart` |
| Mapper | `{name}_mapper.dart` | `login_mapper.dart` |
| Repository | `{name}_repository.dart` | `auth_repository.dart` |
| Repository Impl | `{name}_repository_impl.dart` | `auth_repository_impl.dart` |
| DataSource | `{name}_data_source.dart` | `auth_data_source.dart` |
| Widget | `{name}_widget.dart` | `login_form_widget.dart` |

---

## ✅ Import 순서

```dart
// 1. Dart 기본 라이브러리
import 'dart:async';
import 'dart:math';

// 2. Flutter 패키지
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// 3. 서드파티 패키지 (알파벳 순)
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

// 4. 프로젝트 내부 파일 (상대 경로 사용)
import '../../domain/login/login_entity.dart';
import '../../domain/login/login_repository.dart';
import '../login_state.dart';
```

---

## ✅ 새 Feature 추가 체크리스트

**프로젝트에 새로운 기능을 추가할 때 다음 순서를 따르세요:**

### 1️⃣ 폴더 구조 생성
```bash
mkdir -p lib/features/{feature_name}/data/{sub_feature}/data_source
mkdir -p lib/features/{feature_name}/domain/{sub_feature}
mkdir -p lib/features/{feature_name}/presentation/{sub_feature}/widgets
```

### 2️⃣ Domain Layer 작성
- [ ] Entity 정의 (`{name}_entity.dart`)
- [ ] Repository 인터페이스 정의 (`{name}_repository.dart`)

### 3️⃣ Data Layer 작성
- [ ] DTO 정의 with Freezed (`{name}_dto.dart`)
- [ ] Mapper 작성 (`{name}_mapper.dart`)
- [ ] DataSource 인터페이스 (`{name}_data_source.dart`)
- [ ] DataSource 구현 (`{name}_data_source_impl.dart`)
- [ ] Repository 구현 (`{name}_repository_impl.dart`)

### 4️⃣ Presentation Layer 작성
- [ ] State 정의 with Freezed (`{name}_state.dart`)
- [ ] Provider 작성 with Riverpod (`{name}_provider.dart`)
- [ ] Screen 작성 (`{name}_screen.dart`)
- [ ] 필요한 Widget 작성 (`widgets/`)

### 5️⃣ 코드 생성
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 6️⃣ 테스트 작성
- [ ] Unit Test (Repository, Mapper)
- [ ] Widget Test (Screen)

---

## 📎 관련 문서
- **네이밍 규칙**: `naming.md`
- **DTO 설계**: `dto.md`
- **Mapper 설계**: `mapper.md`
- **DataSource 설계**: `data_source.md`
- **Repository 설계**: `repository.md`
- **State 관리**: `state.md`
- **Provider 설계**: `provider.md`
