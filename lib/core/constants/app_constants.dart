/// 앱 전역 상수
/// 실제 값은 .env 파일에서 관리 — 이 파일은 기본값/구조만 정의
class AppConstants {
  AppConstants._();

  // Supabase
  // TODO: .env 파일에서 읽도록 교체 (flutter_dotenv 패키지 추가 후)
  static const String supabaseUrl = 'YOUR_SUPABASE_URL';
  static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';

  // Google OAuth
  static const String googleClientIdAndroid = 'YOUR_ANDROID_CLIENT_ID';
  static const String googleClientIdWeb = 'YOUR_WEB_CLIENT_ID';

  // Google Calendar API scope
  static const List<String> googleScopes = [
    'email',
    'profile',
    'https://www.googleapis.com/auth/calendar',
  ];

  // 동기화
  static const Duration syncInterval = Duration(minutes: 15);
  static const int syncConflictWindowMs = 5000; // 5초 이내 충돌은 서버 우선

  // 페이지 크기
  static const int pageSize = 50;

  // 앱 정보
  static const String appName = 'ChaenTime';
  static const String appVersion = '0.1.0';
}
