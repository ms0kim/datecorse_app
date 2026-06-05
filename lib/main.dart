import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_naver_map/flutter_naver_map.dart';
// TODO: 카카오 SDK 패키지 추가 후 아래 주석 해제
// import 'package:kakao_flutter_sdk_user/kakao_flutter_sdk_user.dart';
import 'core/constants/api_keys.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 상태바 스타일 설정
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );

  // Kakao SDK 초기화
  // TODO: pubspec.yaml에 kakao_flutter_sdk_user: ^1.9.1 추가 후 주석 해제
  // if (ApiKeys.kakaoNativeAppKey.isNotEmpty) {
  //   KakaoSdk.init(
  //     nativeAppKey: ApiKeys.kakaoNativeAppKey,
  //     javaScriptAppKey: ApiKeys.kakaoJavaScriptKey,
  //   );
  // }

  // Supabase 초기화
  if (ApiKeys.supabaseUrl.isNotEmpty) {
    await Supabase.initialize(
      url: ApiKeys.supabaseUrl,
      anonKey: ApiKeys.supabaseAnonKey,
    );
  }

  // Naver Map 초기화 (새로운 API 사용)
  if (ApiKeys.naverMapsClientId.isNotEmpty) {
    await NaverMapSdk.instance.initialize(
      clientId: ApiKeys.naverMapsClientId,
      onAuthFailed: (error) {
        debugPrint('Naver Map Auth Failed: $error');
      },
    );
  }

  runApp(
    const ProviderScope(
      child: DateCourseApp(),
    ),
  );
}
