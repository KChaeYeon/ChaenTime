@echo off
echo ========================================
echo ChaenTime Flutter 프로젝트 초기 설정
echo ========================================
echo.

REM Flutter SDK 확인
flutter --version
if %errorlevel% neq 0 (
    echo [오류] Flutter SDK가 설치되지 않았습니다.
    echo https://flutter.dev/docs/get-started/install 에서 설치하세요.
    pause
    exit /b 1
)

REM env.dart 파일 확인
if not exist "lib\core\constants\env.dart" (
    echo [경고] env.dart 파일이 없습니다.
    echo lib\core\constants\env.dart.example 을 복사하여
    echo lib\core\constants\env.dart 로 만들고 실제 키를 입력하세요.
    echo.
    copy lib\core\constants\env.dart.example lib\core\constants\env.dart
    echo env.dart 파일이 생성되었습니다. 실제 키를 입력해주세요.
    pause
)

REM 패키지 설치
echo [1/3] 패키지 설치 중...
flutter pub get
if %errorlevel% neq 0 (
    echo 패키지 설치 실패
    pause
    exit /b 1
)

REM 코드 생성
echo [2/3] 코드 생성 중 (Drift + Riverpod)...
dart run build_runner build --delete-conflicting-outputs
if %errorlevel% neq 0 (
    echo 코드 생성 실패
    pause
    exit /b 1
)

echo [3/3] 완료!
echo.
echo ========================================
echo 설정이 완료되었습니다.
echo flutter run -d windows 로 실행하세요.
echo ========================================
pause
