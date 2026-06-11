# ChaenTime — 개인 운영 시스템

Flutter 기반 개인 일정·할 일·목표·습관·메모 통합 관리 앱.  
Android, Windows, iPadOS 단일 코드베이스 지원.

## 주요 기능

- **Today View** — 오늘 일정(Google Calendar) + 할 일 요약
- **캘린더** — 월별 뷰 + Google Calendar 양방향 동기화
- **할 일** — 우선순위·마감일 기반 태스크 관리
- **목표** — 장기 목표 설정 및 진행률 추적 (Phase 2)
- **메모** — 자유 형식 메모 (태그·폴더 지원)

## 기술 스택

| 영역 | 기술 |
|------|------|
| 프레임워크 | Flutter 3.x (Dart) |
| 상태 관리 | flutter_riverpod ^2.5.1 |
| 로컬 DB | drift (SQLite) ^2.18.0 |
| 백엔드 | Supabase (Auth + Realtime + RLS) |
| 인증 | Google Sign-In (OAuth 2.0) |
| 라우팅 | go_router ^14.2.0 |
| 캘린더 UI | table_calendar ^3.1.2 |

## 시작하기

### 1. 사전 요구사항

- Flutter SDK 3.3.0 이상 설치
- Supabase 프로젝트 생성
- Google Cloud Console에서 OAuth 2.0 클라이언트 ID 발급

### 2. 환경 설정

```bash
# env.dart 파일 생성
cp lib/core/constants/env.dart.example lib/core/constants/env.dart
# 에디터로 env.dart 열어서 실제 키 값 입력
```

### 3. 패키지 설치

```bash
flutter pub get
```

### 4. 코드 생성 (Drift + Riverpod)

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 5. 폰트 다운로드

`assets/fonts/` 폴더에 Noto Sans KR 폰트 파일 3개 추가:
- NotoSansKR-Regular.ttf
- NotoSansKR-Medium.ttf
- NotoSansKR-Bold.ttf

> Google Fonts에서 무료 다운로드: https://fonts.google.com/noto/specimen/Noto+Sans+KR

### 6. 실행

```bash
# Android
flutter run -d android

# Windows
flutter run -d windows
```

## 프로젝트 구조

```
lib/
├── app/          # 라우팅, 테마
├── core/         # 상수, 확장, 유틸
├── data/
│   ├── local/    # Drift DB (tables, DAOs)
│   ├── remote/   # Supabase 클라이언트
│   └── repositories/  # 데이터 접근 레이어
├── domain/
│   ├── models/   # 도메인 모델
│   └── providers/ # Riverpod providers
└── ui/           # 화면별 위젯
```

## 보안 주의사항

다음 파일들은 절대 Git에 커밋하지 마세요:

- `lib/core/constants/env.dart`
- `google-services.json`
- `android/key.properties`
- `*.keystore`, `*.jks`

## 개발 로드맵

| 단계 | 내용 | 상태 |
|------|------|------|
| Phase 1 | Today View + 기본 CRUD + Google 로그인 | 🔨 개발 중 |
| Phase 2 | Google Calendar 동기화 + 오프라인 지원 | 📋 계획 |
| Phase 3 | 목표·습관 추적 + 통계 | 📋 계획 |
| Phase 4 | AI 어시스턴트 + 협업 | 📋 계획 |
