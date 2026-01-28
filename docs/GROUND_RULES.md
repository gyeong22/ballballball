# Git 브랜치 전략 및 커밋 규칙

## 🌿 브랜치 전략

### 브랜치 구조 (GitHub Flow 기반)

```
main (배포 브랜치)
  ├── develop (개발 통합 브랜치)
  │     ├── feature/be-기능명 (백엔드 기능 개발)
  │     ├── feature/fe-기능명 (프론트엔드 기능 개발)
  │     ├── fix/be-버그명 (백엔드 버그 수정)
  │     ├── fix/fe-버그명 (프론트엔드 버그 수정)
  │     └── hotfix/긴급수정명 (긴급 수정)
```

### 브랜치 종류 및 명명 규칙

#### 1. main 브랜치

- **용도**: 프로덕션 배포용 브랜치
- **보호 규칙**: 직접 push 금지, PR을 통한 merge만 허용
- **merge 조건**: develop 브랜치에서 충분한 테스트 완료 후

#### 2. develop 브랜치

- **용도**: 개발 중인 기능들의 통합 브랜치
- **merge 대상**: feature, fix 브랜치들
- **주의사항**: 항상 안정적인 상태 유지

#### 3. feature/be-기능명, feature/fe-기능명 브랜치

- **용도**: 새로운 기능 개발 (백엔드/프론트엔드 구분)
- **백엔드 명명 예시**:
  - `feature/be-user-login` - 사용자 로그인 API
  - `feature/be-movie-recommendation` - 영화 추천 알고리즘
  - `feature/be-comment-crud` - 댓글 CRUD API
- **프론트엔드 명명 예시**:
  - `feature/fe-user-login` - 로그인 폼 컴포넌트
  - `feature/fe-movie-card` - 영화 카드 UI
  - `feature/fe-comment-section` - 댓글 섹션 컴포넌트
- **생성 기준**: develop 브랜치에서 분기
- **merge 대상**: develop 브랜치

#### 4. fix/be-버그명, fix/fe-버그명 브랜치

- **용도**: 버그 수정 (백엔드/프론트엔드 구분)
- **백엔드 명명 예시**:
  - `fix/be-login-error` - 로그인 토큰 오류
  - `fix/be-database-connection` - DB 연결 오류
- **프론트엔드 명명 예시**:
  - `fix/fe-image-upload-bug` - 이미지 업로드 버그
  - `fix/fe-layout-overflow` - 레이아웃 깨짐
- **생성 기준**: develop 브랜치에서 분기
- **merge 대상**: develop 브랜치

#### 5. hotfix/긴급수정명 브랜치

- **용도**: 프로덕션 환경의 긴급 버그 수정
- **명명 예시**: `hotfix/critical-security-patch`
- **생성 기준**: main 브랜치에서 분기
- **merge 대상**: main과 develop 브랜치 모두

### 브랜치 생성 및 삭제 규칙

#### 생성 시점

- 새로운 기능 개발 시작 전
- 버그 수정 작업 시작 전
- 한 사람당 하나의 브랜치에서 작업 (동시 작업 지양)

#### 삭제 시점

- PR이 승인되고 merge된 후
- 로컬 브랜치: `git branch -d 브랜치명`
- 원격 브랜치: GitLab에서 자동 삭제 또는 `git push origin --delete 브랜치명`

### 왜 백엔드/프론트엔드를 구분하나요?

- **시각적 명확성**: 브랜치 목록만 보고도 어느 영역 작업인지 즉시 파악 가능
- **리뷰 효율성**: PR 리뷰 시 담당 개발자를 쉽게 지정 가능
- **충돌 최소화**: 백엔드와 프론트엔드 작업이 명확히 분리되어 merge 충돌 감소
- **확장성**: 향후 저장소 분리 시 마이그레이션 용이

---

## 💬 커밋 메시지 규칙

### 커밋 메시지 구조

```
[타입] 제목 (50자 이내)

본문 (선택사항, 72자마다 줄바꿈)
- 무엇을 변경했는지
- 왜 변경했는지

Footer (선택사항)
- 이슈 번호 참조
```

### 커밋 타입

| 타입 | 설명 | 예시 |
|------|------|------|
| Feat | 새로운 기능 추가 | feat: 사용자 로그인 기능 구현 |
| Fix | 버그 수정 | fix: 로그인 시 토큰 만료 오류 해결 |
| Design | CSS, UI 디자인 변경 | design: 메인 페이지 레이아웃 수정 |
| Style | 코드 포맷팅, 세미콜론 등 | style: 코드 컨벤션 적용 |
| Refactor | 코드 리팩토링 | refactor: 사용자 인증 로직 개선 |
| Comment | 주석 추가 및 변경 | comment: 알고리즘 로직 주석 추가 |
| Docs | 문서 수정 | docs: README 설치 가이드 업데이트 |
| Test | 테스트 코드 추가/수정 | test: 로그인 API 테스트 케이스 추가 |
| Chore | 빌드, 설정 파일 수정 | chore: Django settings 환경변수 분리 |
| Rename | 파일/폴더명 변경 | rename: utils.py를 helpers.py로 변경 |
| Remove | 파일 삭제 | remove: 미사용 컴포넌트 삭제 |

### 커밋 메시지 작성 원칙

#### 1. 제목은 명령문으로 작성

- ❌ 로그인 기능을 추가했음
- ✅ feat: 로그인 기능 구현

#### 2. 제목과 본문은 한 줄 띄워 분리

```
feat: 영화 추천 알고리즘 구현

- 사용자 취향 기반 협업 필터링 적용
- 평점 가중치 계산 로직 추가
```

#### 3. 본문에는 "무엇을", "왜" 변경했는지 작성

- 어떻게 변경했는지는 코드를 보면 알 수 있음
- 의도와 맥락을 남기는 것이 중요

#### 4. 하나의 커밋에는 하나의 논리적 변경사항만

- 기능 추가와 버그 수정을 한 커밋에 섞지 않음

### 커밋 시점

#### 커밋해야 하는 경우

- ✅ 하나의 기능이 완성되었을 때
- ✅ 버그를 수정했을 때
- ✅ 리팩토링이 완료되었을 때
- ✅ 의미 있는 작업 단위가 끝났을 때
- ✅ 하루 작업을 마칠 때 (진행 중이어도 WIP 표시)

#### 커밋하지 말아야 하는 경우

- ❌ 코드가 동작하지 않을 때
- ❌ 테스트를 통과하지 못할 때
- ❌ 너무 많은 변경사항을 한 번에 커밋할 때

### 특수한 경우의 커밋

#### 작업 중인 코드 (WIP - Work In Progress)

```
wip: 영화 추천 알고리즘 구현 중

- 아직 테스트 필요
- 내일 마저 작업 예정
```

#### 되돌리기 (Revert)

```
revert: "로그인 기능 구현" 커밋 되돌림

- 예상치 못한 보안 이슈 발견
- Issue #123 참조
```

## 🔄 작업 프로세스

### 1. 작업 시작

```bash
# 1. develop 브랜치로 이동
git checkout develop

# 2. 최신 코드 받아오기
git pull origin develop

# 3. 새 브랜치 생성 및 이동
git checkout -b feature/movie-companion_detail

# 4. 작업 진행...
```

### 2. 작업 중

```bash
# 1. 변경사항 확인
git status

# 2. 스테이징
git add .
# 또는 특정 파일만
git add path/to/file

# 3. 커밋
git commit -m "[Feat] 영화 상세 페이지 구현"

# 4. 원격 저장소에 푸시
git push origin feature/movie-companion_detail
```

### 3. MR(Merge Request) 생성

1. GitLab에서 MR 생성
2. **MR 제목**: `feat: 영화 상세 페이지 구현`
3. **MR 설명 템플릿**:
   ```markdown
   ## 작업 내용
   - 영화 상세 정보 API 연동
   - 댓글 기능 UI 구현
   
   ## 변경 사항
   - `views/MovieDetail.vue` 추가
   - `api/movies.js`에 getMovieDetail 함수 추가
   
   ## 테스트 완료 사항
   - [ ] 영화 정보 정상 표시
   - [ ] 댓글 CRUD 동작 확인
   
   ## 참고 사항
   - 이슈 #45 해결
   ```
4. 리뷰어 지정 (최소 1명 이상)

### 4. 코드 리뷰 및 Merge

1. 팀원의 리뷰 대기
2. 수정 요청사항 반영
3. 승인 후 **Squash and Merge** 또는 **Merge**
4. 브랜치 삭제

---

## 🚨 충돌 해결 가이드

### 충돌 발생 시 대응 절차

```bash
# 1. 최신 develop 받아오기
git checkout develop
git pull origin develop

# 2. 작업 브랜치로 돌아가기
git checkout feature/my-feature

# 3. develop 내용 병합
git merge develop

# 4. 충돌 해결
# - VS Code 등에서 충돌 부분 수정
# - <<<<<<<, =======, >>>>>>> 표시 제거

# 5. 해결 후 스테이징 및 커밋
git add .
git commit -m "[Fix] develop 브랜치와 충돌 해결"

# 6. 푸시
git push origin feature/my-feature
```

### 충돌 예방 방법

1. **자주 pull 받기**: 최소 하루 1회 이상
2. **작은 단위로 자주 커밋**: 변경사항이 적을수록 충돌 가능성 감소
3. **같은 파일 동시 작업 피하기**: 사전에 작업 영역 조율
4. **빠른 merge**: 브랜치를 오래 유지하지 않기

---

## 📊 브랜치 및 커밋 점검 체크리스트

### 프로젝트 종료 시 확인사항

- [ ] 모든 브랜치가 적절한 명명 규칙을 따랐는가?
- [ ] 불필요한 브랜치가 삭제되었는가?
- [ ] 커밋 메시지가 일관된 형식을 따랐는가?
- [ ] 각 커밋이 하나의 논리적 변경사항만 포함하는가?
- [ ] WIP 커밋이 최종 버전에 남아있지 않은가?
- [ ] main 브랜치가 안정적인 상태인가?
- [ ] README에 브랜치 전략과 커밋 규칙이 문서화되었는가?

### README에 포함할 내용

```markdown
## Git 관리 전략

### 브랜치 운영 결과
- 총 생성 브랜치 수: XX개
- main: 프로덕션 배포
- develop: 개발 통합
- feature 브랜치: XX개 (기능별 목록)
- fix 브랜치: XX개 (버그 수정 목록)

### 커밋 통계
- 총 커밋 수: XXX개
- 팀원별 커밋 수: 
  - 홍길동: XX개
  - 김철수: XX개

### 주요 이슈 및 해결
1. 브랜치 충돌 발생 (YYYY-MM-DD)
   - 원인: 동시에 같은 파일 수정
   - 해결: 작업 영역 사전 조율로 재발 방지

[GitLab 커밋 히스토리 스크린샷]
```



### 백엔드/프론트엔드 커밋 예시

#### 백엔드 커밋

```
feat: 사용자 로그인 API 구현
fix: 데이터베이스 연결 풀 설정 오류 수정
refactor: JWT 토큰 검증 로직 개선
```

#### 프론트엔드 커밋

```
feat: 로그인 폼 컴포넌트 구현
design: 메인 페이지 반응형 레이아웃 적용
fix: 이미지 업로드 시 미리보기 버그 수정
```