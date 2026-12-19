import 'package:flutter/material.dart';
import 'package:flutter_logcat/flutter_logcat.dart';
import 'package:naver_login_sdk/naver_login_sdk.dart';

const urlScheme = 'flutterNaverLogin';      // Only iOS, Android was not used.
const clientId = 'KH4kCq8piNCS57oematF';    // iOS - consumerKey
const clientSecret = 'sXQTGsyP39';          // iOS - consumerSecret
const clientName = "Flutter NaverLogin";    // iOS - appName

/// ISSUE]
/// e-mail: noccippuca@gmail.com
///
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Init - Change your API Key.
  await NaverLoginSDK.initialize(
    urlScheme: urlScheme,
    clientId: clientId,
    clientSecret: clientSecret,
    clientName: clientName
  );

  runApp(MaterialApp(
    home: const MyApp())
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  /// Show a toast-like message (SnackBar) and write the same message to the log.
  void _toast(String message) {
    Log.i(message);
    if (!mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
  }

  OAuthLoginCallback _loginCallback(String tag) {
    return OAuthLoginCallback(
      onSuccess: () => _toast("$tag onSuccess"),
      onFailure: (httpStatus, message) =>
          _toast("$tag onFailure\nhttpStatus:$httpStatus\nmessage:$message"),
      onError: (errorCode, message) =>
          _toast("$tag onError\nerrorCode:$errorCode\nmessage:$message"),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: FittedBox(child: Text("Flutter-NaverLoginSDK Demo")),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  NaverLoginButton(
                    onPressed: (userProfile) {
                      _toast(userProfile == null
                          ? 'NaverLoginButton: login failed (userProfile:null)'
                          : 'NaverLoginButton: $userProfile');
                    },
                    width: 200,
                  ),
                  SizedBox(height: 9.0,),
                  NaverLogoutButton(
                    onPressed: (isLogout) {
                      _toast('NaverLogoutButton isLogout:$isLogout');
                    },
                    // custom
                    style: NaverLogoutButtonStyle(
                        language: NaverButtonLanguage.english,
                        mode: NaverButtonMode.green
                    ),
                    width: 200,
                  ),
                  SizedBox(height: 12.0,),
                  ElevatedButton(
                    onPressed: () async {
                      final bool isLogin = await NaverLoginSDK.login(
                        callback: _loginCallback("login"),
                      );
                      if (!isLogin) {
                        _toast('login result: false');
                        return;
                      }

                      final userProfile = await NaverLoginSDK.profile();
                      _toast('login result: true\nuserProfile:$userProfile');
                    },
                    child: Text("Login"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // ignore: deprecated_member_use
                      NaverLoginSDK.refresh(callback: _loginCallback("refresh"));
                    },
                    child: Text("Refresh"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      NaverLoginSDK.profile(callback: ProfileCallback(
                        onError: (errorCode, message) {
                          _toast("profile onError\nerrorCode:$errorCode\nmessage:$message");
                        },
                        onFailure: (httpStatus, message) {
                          _toast("profile onFailure\nhttpStatus:$httpStatus\nmessage:$message");
                        },
                        onSuccess: (resultCode, message, response) {
                          final profile = NaverLoginProfile.fromJson(response: response);
                          _toast("profile onSuccess\nresultCode:$resultCode, message:$message\n$profile");
                        },
                      ));
                    },
                    child: Text("Profile"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      NaverLoginSDK.logout(callback: OAuthLogoutCallback(
                        onSuccess: () {
                          _toast("logout onSuccess");
                        },
                        onFailure: (httpStatus, message) {
                          _toast("logout onFailure\nhttpStatus:$httpStatus\nmessage:$message");
                        },
                      ));
                    },
                    child: Text("Logout"),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      final bool isLogoutRelease = await NaverLoginSDK.logout(isForced: true);
                      _toast('release isLogoutRelease:$isLogoutRelease');
                    },
                    child: Text("Release"),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      final String version = await NaverLoginSDK.getVersion();
                      _toast("getVersion:$version");
                    },
                    child: Text("Version"),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      final tokenType = await NaverLoginSDK.getTokenType();
                      _toast("tokenType:$tokenType");
                    },
                    child: Text("TokenType"),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      final expireAt = await NaverLoginSDK.getExpireAt();
                      _toast("expireAt:$expireAt");
                    },
                    child: Text("ExpireAt(Time)"),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      final accessToken = await NaverLoginSDK.getAccessToken();
                      _toast("accessToken:$accessToken");
                    },
                    child: Text("AccessToken"),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      final refreshToken = await NaverLoginSDK.getRefreshToken();
                      _toast("refreshToken:$refreshToken");
                    },
                    child: Text("RefreshToken"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
