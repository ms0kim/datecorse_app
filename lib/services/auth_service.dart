import 'dart:io';
import 'package:flutter/foundation.dart';
import '../providers/auth_provider.dart';

/// 인증 예외
class AuthException implements Exception {
  final String message;
  final String? code;

  const AuthException(this.message, {this.code});

  @override
  String toString() => 'AuthException: $message (code: $code)';
}

/// 인증 서비스
/// 카카오 SDK와 Apple Sign-In을 연동합니다.
///
/// 필요한 패키지:
/// - kakao_flutter_sdk_user: ^1.9.1
/// - sign_in_with_apple: ^5.0.0
class AuthService {
  // 저장된 사용자 정보 (실제로는 secure storage 사용)
  User? _cachedUser;

  /// 현재 로그인된 사용자 가져오기
  Future<User?> getCurrentUser() async {
    // TODO: Secure Storage에서 토큰 확인 후 사용자 정보 반환
    // 실제 구현에서는 저장된 토큰으로 자동 로그인 처리
    return _cachedUser;
  }

  /// 카카오 로그인
  ///
  /// pubspec.yaml에 추가 필요:
  /// ```yaml
  /// dependencies:
  ///   kakao_flutter_sdk_user: ^1.9.1
  /// ```
  ///
  /// AndroidManifest.xml 설정:
  /// ```xml
  /// <activity android:name="com.kakao.sdk.flutter.AuthCodeHandlerActivity">
  ///   <intent-filter>
  ///     <action android:name="android.intent.action.VIEW" />
  ///     <category android:name="android.intent.category.DEFAULT" />
  ///     <category android:name="android.intent.category.BROWSABLE" />
  ///     <data android:host="oauth" android:scheme="kakao{NATIVE_APP_KEY}" />
  ///   </intent-filter>
  /// </activity>
  /// ```
  ///
  /// Info.plist 설정:
  /// ```xml
  /// <key>CFBundleURLTypes</key>
  /// <array>
  ///   <dict>
  ///     <key>CFBundleURLSchemes</key>
  ///     <array>
  ///       <string>kakao{NATIVE_APP_KEY}</string>
  ///     </array>
  ///   </dict>
  /// </array>
  /// <key>LSApplicationQueriesSchemes</key>
  /// <array>
  ///   <string>kakaokompassauth</string>
  ///   <string>kakaolink</string>
  /// </array>
  /// ```
  Future<User> signInWithKakao() async {
    try {
      // ============================================
      // TODO: 실제 카카오 SDK 연동 코드
      // ============================================
      //
      // import 'package:kakao_flutter_sdk_user/kakao_flutter_sdk_user.dart';
      //
      // // 카카오톡 설치 여부 확인
      // if (await isKakaoTalkInstalled()) {
      //   try {
      //     // 카카오톡으로 로그인
      //     OAuthToken token = await UserApi.instance.loginWithKakaoTalk();
      //   } catch (error) {
      //     // 카카오톡 로그인 실패 시 카카오 계정으로 로그인
      //     OAuthToken token = await UserApi.instance.loginWithKakaoAccount();
      //   }
      // } else {
      //   // 카카오톡 미설치 시 카카오 계정으로 로그인
      //   OAuthToken token = await UserApi.instance.loginWithKakaoAccount();
      // }
      //
      // // 사용자 정보 요청
      // kakao.User kakaoUser = await UserApi.instance.me();
      //
      // final user = User(
      //   id: kakaoUser.id.toString(),
      //   email: kakaoUser.kakaoAccount?.email,
      //   name: kakaoUser.kakaoAccount?.profile?.nickname,
      //   profileImageUrl: kakaoUser.kakaoAccount?.profile?.profileImageUrl,
      //   provider: AuthProvider.kakao,
      // );
      //
      // // 서버에 로그인 요청 (토큰 발급)
      // await _sendToServer(token.accessToken, AuthProvider.kakao);
      //
      // _cachedUser = user;
      // return user;

      // 개발용 Mock 데이터
      await Future.delayed(const Duration(seconds: 1));

      final user = User(
        id: 'kakao_${DateTime.now().millisecondsSinceEpoch}',
        email: 'user@kakao.com',
        name: '카카오 사용자',
        profileImageUrl: null,
        provider: AuthProvider.kakao,
      );

      _cachedUser = user;
      return user;
    } catch (e) {
      debugPrint('Kakao login error: $e');
      throw const AuthException('카카오 로그인에 실패했습니다.', code: 'kakao_login_failed');
    }
  }

  /// Apple 로그인
  ///
  /// pubspec.yaml에 추가 필요:
  /// ```yaml
  /// dependencies:
  ///   sign_in_with_apple: ^5.0.0
  /// ```
  ///
  /// Xcode에서 Sign In with Apple capability 추가 필요
  ///
  /// Apple Developer Console에서:
  /// 1. App ID에 Sign In with Apple 활성화
  /// 2. Service ID 생성 (웹 로그인용)
  /// 3. Key 생성
  Future<User> signInWithApple() async {
    if (!Platform.isIOS && !Platform.isMacOS) {
      throw const AuthException(
        'Apple 로그인은 iOS/macOS에서만 사용 가능합니다.',
        code: 'platform_not_supported',
      );
    }

    try {
      // ============================================
      // TODO: 실제 Apple Sign-In 연동 코드
      // ============================================
      //
      // import 'package:sign_in_with_apple/sign_in_with_apple.dart';
      //
      // final credential = await SignInWithApple.getAppleIDCredential(
      //   scopes: [
      //     AppleIDAuthorizationScopes.email,
      //     AppleIDAuthorizationScopes.fullName,
      //   ],
      // );
      //
      // // credential.identityToken을 서버로 전송하여 검증
      // final user = User(
      //   id: credential.userIdentifier ?? '',
      //   email: credential.email,
      //   name: '${credential.givenName ?? ''} ${credential.familyName ?? ''}',
      //   profileImageUrl: null,
      //   provider: AuthProvider.apple,
      // );
      //
      // // 서버에 로그인 요청 (토큰 발급)
      // await _sendToServer(credential.identityToken!, AuthProvider.apple);
      //
      // _cachedUser = user;
      // return user;

      // 개발용 Mock 데이터
      await Future.delayed(const Duration(seconds: 1));

      final user = User(
        id: 'apple_${DateTime.now().millisecondsSinceEpoch}',
        email: 'user@icloud.com',
        name: 'Apple 사용자',
        profileImageUrl: null,
        provider: AuthProvider.apple,
      );

      _cachedUser = user;
      return user;
    } catch (e) {
      debugPrint('Apple login error: $e');
      throw const AuthException('Apple 로그인에 실패했습니다.', code: 'apple_login_failed');
    }
  }

  /// 로그아웃
  Future<void> signOut() async {
    try {
      // TODO: 카카오 로그아웃
      // await UserApi.instance.logout();

      // TODO: 서버 토큰 무효화
      // await _api.logout();

      // 로컬 사용자 정보 삭제
      _cachedUser = null;

      // TODO: Secure Storage 토큰 삭제
    } catch (e) {
      debugPrint('Sign out error: $e');
      throw const AuthException('로그아웃에 실패했습니다.', code: 'signout_failed');
    }
  }

  /// 회원 탈퇴
  Future<void> deleteAccount() async {
    try {
      // TODO: 카카오 연결 해제
      // await UserApi.instance.unlink();

      // TODO: 서버에 회원 탈퇴 요청
      // await _api.deleteAccount();

      _cachedUser = null;
    } catch (e) {
      debugPrint('Delete account error: $e');
      throw const AuthException('회원 탈퇴에 실패했습니다.', code: 'delete_failed');
    }
  }

  /// 서버로 소셜 로그인 토큰 전송
  Future<void> _sendToServer(String token, AuthProvider provider) async {
    // TODO: 백엔드 서버에 토큰 전송하여 JWT 발급받기
    // final response = await _api.socialLogin(
    //   token: token,
    //   provider: provider.name,
    // );
    // await _secureStorage.write(key: 'access_token', value: response.accessToken);
    // await _secureStorage.write(key: 'refresh_token', value: response.refreshToken);
  }
}
