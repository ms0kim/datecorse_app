/// API 키 관리
/// 주의: 실제 배포 시에는 환경 변수 또는 보안 저장소를 사용하세요.
class ApiKeys {
  // OpenAI API Key - flutter_dotenv 또는 --dart-define으로 주입 권장
  static const String openAiApiKey = String.fromEnvironment(
    'OPENAI_API_KEY',
    defaultValue: '',
  );

  // Naver Maps Client ID
  static const String naverMapsClientId = String.fromEnvironment(
    'NAVER_MAPS_CLIENT_ID',
    defaultValue: '',
  );

  // Supabase
  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: '',
  );

  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: '',
  );

  // Kakao SDK Native App Key
  // https://developers.kakao.com 에서 앱 생성 후 발급
  static const String kakaoNativeAppKey = String.fromEnvironment(
    'KAKAO_NATIVE_APP_KEY',
    defaultValue: '',
  );

  // Kakao SDK JavaScript Key (웹용)
  static const String kakaoJavaScriptKey = String.fromEnvironment(
    'KAKAO_JAVASCRIPT_KEY',
    defaultValue: '',
  );
}
