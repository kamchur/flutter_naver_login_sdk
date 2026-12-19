| [한국어](https://github.com/Lagerstroemia-Indica/flutter_naver_login_sdk/blob/main/translations/ko-KR/README.md) | [English](https://github.com/Lagerstroemia-Indica/flutter_naver_login_sdk/blob/main/packages/NaverLoginSDK/README.md) | [日本語](https://github.com/Lagerstroemia-Indica/flutter_naver_login_sdk/blob/main/translations/ja-JP/README.md) | <br/>

[![Pub Version](https://img.shields.io/pub/v/naver_login_sdk?color=blue)](https://pub.dev/packages/naver_login_sdk)
[![Static Badge](https://img.shields.io/badge/ios-v5.2.1-darkorange)](https://github.com/naver/naveridlogin-sdk-ios-swift)
[![Static Badge](https://img.shields.io/badge/android-v5.11.0-deepgreen)](https://github.com/naver/naveridlogin-sdk-android)


# NaverLoginSDK

Flutter Naver Login SDK Package<br/><br/>
Naver is a leading web service in South Korea. Since almost every citizen uses it, incorporating Naver Login would be an excellent choice if you're targeting South Korean users. It supports only iOS and Android OS. Please follow the guidelines below for setup. If you like ❤ this project, it will motivate us to provide more services in the future.

<br/>

## Getting Started

- [Install](#install)
- [Common Setting](#common)
- [Usage](#usage)
- [Login](#login)
- [Logout](#logout)
- [User Profile](#profile)
- [Functions](#functions)
- [LoginButtonWidget](#naverloginbutton)
- [LogoutButtonWidget](#naverlogoutbutton)
- [About](#about)

<br/>

## Install
Please refer to this [https://pub.dev/packages/naver_login_sdk/install](https://pub.dev/packages/naver_login_sdk/install) for installation instructions.
```shell
flutter pub add naver_login_sdk
```

### Requirements (`4.0.0+`)
| Platform / Tool | Minimum Requirement |
|-----------------|---------------------|
| Flutter SDK     | `>=3.44.0` (Breaking Change) |
| Dart SDK        | `^3.5.3` |
| iOS             | `15.0+` / Xcode `16.0+` (Swift Package Manager & CocoaPods supported) |
| Android         | `compileSdk 35` / `minSdk 23` / `JDK 17+` (AGP 9+ built-in Kotlin supported) |

<br/>

## Common
First, visit [the Naver Developer Center](https://developers.naver.com/main/). Click on the Application > My Applications > Register Application button at the top of the page.
Select your application and find the Client ID and Client Secret in the "Overview" section. You will need these later for registration in your Flutter project. <br/>
<img src="https://github.com/user-attachments/assets/3ccfb285-d2c4-4030-b635-922297fd8806" alt="img" width="300"> <br/><br/>
Next, click on the API Settings tab and add environments under the "Login Open API Service Environment" section. Add both iOS and Android.
For iOS, you must include a URL Scheme. <br/>
(Snake or Camel case is recommended. If unfamiliar, lowercase text will suffice)
For the Download URL, you can enter anything if there is no specific website.<br/>
<img src="https://github.com/user-attachments/assets/74f70f9f-1f24-4dec-ac02-474b39bcc34f" alt="iOS URL Scheme img" width="300">



<br/>

## iOS
| iOS | IDE | Dependency Manager |
|-----|-----|--------------------|
| 15.0 🔼 | Xcode 16.0 🔼 | Swift Package Manager / CocoaPods |

* **Swift Package Manager (SPM)**: Supported out of the box (`Package.swift` uses [naveridlogin-sdk-ios-swift](https://github.com/naver/naveridlogin-sdk-ios-swift) `5.2.1+`). No Podfile configuration is needed.
* **CocoaPods**: If your project uses CocoaPods, ensure your `ios/Podfile` sets `platform :ios, '15.0'` or higher.

Refer to [the iOS Development Guide](https://developers.naver.com/docs/login/ios/ios.md) for better understanding. <br/><br/>
Add the following code to the Info.plist file of your iOS project. <br/>
The [URL Scheme] value should match the URL Scheme you added earlier.
#### Info.plist
```xml
  <!--Url Scheme Setting-->
  <key>CFBundleURLTypes</key>
  <array>
      <dict>
          <key>CFBundleTypeRole</key>
          <string>Editor</string>
          <key>CFBundleURLSchemes</key>
          <array>
              <string>[URL Scheme]</string>
          </array>
      </dict>
  </array>
  <!--Query Scheme Setting-->
  <key>LSApplicationQueriesSchemes</key>
  <array>
      <string>naversearchapp</string>
      <string>naversearchthirdlogin</string>
  </array>

  <!--Always IPhone Device(Not used MAC)-->
  <key>LSRequiresIPhoneOS</key>
  <true/>
```
<br/>

If you are using the overridden function `func application(_ app: UIApplication, open url: URL, options:...)` in your AppDelegate, <br/>
you can check the URL Scheme or return it as follows. <br/>

If there are no special conditions, simply return with `super.application(...)` without checking the URL Scheme.
> Note: If your app has migrated to the `UIScene` lifecycle (`FlutterSceneDelegate` / `FlutterImplicitEngineDelegate`), Flutter forwards unhandled URL contexts through its plugin lifecycle delegate. If you use a custom `SceneDelegate`, make sure incoming URLs are forwarded to Flutter's `FlutterPluginSceneLifeCycleDelegate` (or `NidOAuth.shared.handleURL`).

#### AppDelegate.swift
```swift
  override func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {        
      if url.scheme == "[URL Scheme]" {
          return super.application(app, open: url, options: options)
      }
      
      ...

      return true
  }
```

<br/>

## Android
| Compile SDK | Min SDK | JDK (Gradle) |
|-------------|---------|--------------|
| API 35 🔼   | 23 🔼   | 17 🔼        |

Refer to [the Android Development Guide](https://developers.naver.com/docs/login/android/android.md) for better understanding. <br/>
For Android, no additional settings are required. Isn't that great? </br>
* Supports AGP 9+ built-in Kotlin (`android.builtInKotlin=true`) as well as AGP 8.x (requires Flutter `>=3.44.0` and JDK 17+).<br/></br>
If you are using `proguard-rules.pro`, please configure it as follows.

`3.0.0`version add [retrofit pro](https://github.com/square/retrofit/blob/trunk/retrofit/src/main/resources/META-INF/proguard/retrofit2.pro)
```shell
-keep public class com.nhn.android.naverlogin.** {
  public protected *;
}
-keep public class com.navercorp.nid.** {
  public *;
}

# NidProfileDetail protect class field name(Gson Serialization)
-keep class com.navercorp.nid.profile.domain.vo.NidProfileDetail {
    <fields>;
}

# With R8 full mode, it sees no subtypes of Retrofit interfaces since they are created with a Proxy
# and replaces all potential values with null. Explicitly keeping the interfaces prevents this.
-if interface * { @retrofit2.http.* <methods>; }
-keep,allowobfuscation interface <1>

# With R8 full mode generic signatures are stripped for classes that are not
# kept. Suspend functions are wrapped in continuations where the type argument
# is used.
-keep,allowobfuscation,allowshrinking class kotlin.coroutines.Continuation

# R8 full mode strips generic signatures from return types if not kept.
-if interface * { @retrofit2.http.* public *** *(...); }
-keep,allowoptimization,allowshrinking,allowobfuscation class <3>

# With R8 full mode generic signatures are stripped for classes that are not kept.
-keep,allowobfuscation,allowshrinking class retrofit2.Response
```

<p align="right"><a href="#getting-started">🔼</a></p>
<br/>

## Usage

#### import
```dart
import 'package:naver_login_sdk/naver_login_sdk.dart';
```
<br/>

To use the NaverLoginSDK package, you must first run the `initialize()` function in the `main()` function as follows.
The `urlScheme` parameter should be entered if developing for iOS.
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await NaverLoginSDK.initialize(
    urlScheme: urlScheme, 
    clientId: clientId, 
    clientSecret: clientSecret,
    clientName: clientName
  );

  runApp(const MyApp());
}
```

<p align="right"><a href="#getting-started">🔼</a></p>
<br/>

### Login
Congratulations 🎉! You are now at the stage where you can execute 'Login.'
Use the `authenticate()` function to log in, and the `OAuthLoginCallback` listener to check whether the login was successful.


<del>
NaverLoginSDK.authenticate(callback: OAuthLoginCallback(
  onSuccess: () {
    Log.d("onSuccess..");
  },
  onFailure: (httpStatus, message) {
    Log.w("onFailure.. httpStatus:$httpStatus, message:$message");
  },
</del>

```dart
final bool isLogin = await NaverLoginSDK.login();

if (isLogin) {
  Log.d("isLogin!");

  // if you want to know userProfile
  final userProfile = await NaverLoginSDK.profile();
}
```

```dart
// use callback
NaverLoginSDK.login(callback: OAuthLoginCallback(
  onSuccess: () {
    Log.d("onSuccess..");
  },
  onFailure: (httpStatus, message) {
    Log.w("onFailure.. httpStatus:$httpStatus, message:$message");
  },
));
```


<br/>

> In version [![Static Badge](https://img.shields.io/badge/android-v5.10.0-deepgreen)](https://github.com/naver/naveridlogin-sdk-android), there was a bug where `user_cancel` was consistently returned if the Naver app was not installed. This issue occurred when logging in via the web, and it seems to be under investigation. Starting from NaverLoginSDK version `1.0.5`, the issue has been addressed so that if the Naver app is not installed during login, the `onError`'s `message` parameter will return the value `naverapp_not_installed`.

> `2.2.0` stable version. Fixed to enable Android web login.

<p align="right"><a href="#getting-started">🔼</a></p>
<br/>

### Logout
You should also know how to 'logout' after logging in. There are two ways to do so:

1. The `logout()` function only deletes the token stored on the client side. This means the information is reset only on the current smartphone.
2. The `release()` function deletes tokens on both the client and server sides, resetting everything.

`logout()` supports `OAuthLogoutCallback`, and `logout(isForced: true)` replaces the deprecated `release()` function to unlink the account on both client and server.


```dart
final bool isLogout = await NaverLoginSDK.logout();

// or remove cache, like before `release` function.
final bool isLogout = await NaverLoginSDK.logout(isForced: true);
```

```dart
// logout callback
// + 3.1.2 : Added OAuthLogoutCallback listener.
NaverLoginSDK.logout(callback: OAuthLogoutCallback(
  onSuccess: () {
    Log.d("onSuccess..");
  },
  onFailure: (httpStatus, message) {
    Log.w("onFailure.. httpStatus:$httpStatus, message:$message");
  },
));
```

<del>

// release
NaverLoginSDK.release(callback: OAuthLoginCallback(
  onSuccess: () {
    Log.d("onSuccess..");
  },
  onFailure: (httpStatus, message) {
    Log.w("onFailure.. httpStatus:$httpStatus, message:$message");
  },
  onError: (errorCode, message) {
    Log.e("onError.. errorCode:$errorCode, message:$message");
  }
));

</del>


<p align="right"><a href="#getting-started">🔼</a></p>
<br/>


### Profile
To retrieve the user's information after logging in, use the `profile()` function. <br/>
User information is delivered via the `ProfileCallback` listener, and you can use the `NaverLoginProfile` data model class to obtain the details. <br/>
Use `NaverLoginProfile.fromJson(response:)` to automatically parse and utilize user data.


```dart
final userProfile = await NaverLoginSDK.profile();
```


```dart
// use callback
NaverLoginSDK.profile(callback: ProfileCallback(
  onSuccess: (resultCode, message, response) {
    Log.i("onSuccess.. resultCode:$resultCode, message:$message, profile:$response");
    
    final profile = NaverLoginProfile.fromJson(response: response);
    Log.i("profile:$profile");
  },
  onFailure: (httpStatus, message) {
    Log.w("onFailure.. httpsStatus:$httpStatus, message:$message");
  },
  onError: (errorCode, message) {
    Log.e("onError.. message:$message");
  }
));

```

<p align="right"><a href="#getting-started">🔼</a></p>
<br/>

### Functions
| Name             | Feature | Listener | 
|------------------|---------|----------|
| initialize       | API Settings | :x:  |
| ~~authenticate~~ | Login | OAuthLoginCallback |
| login            | Login | OAuthLoginCallback |
| ~~refresh~~          | Token Refresh | OAuthLoginCallback |
| logout           | Logout | OAuthLogoutCallback |
| ~~release~~          | Unlink Account | OAuthLoginCallback |
| profile          | User Information | ProfileCallback |
| getVersion       | 	Library Version Info  | :x:  |
| getTokenType     | 	Token Type Info  | :x:    |
| getExpireAt      | Token Expiry Time  | :x:    |
| getAccessToken   | Access Token Info  | :x:  |
| getRefreshToken  | Refresh Token Info  | :x:  |

<p align="right"><a href="#getting-started">🔼</a></p>
<br/>

## Widgets
<a href="https://developers.naver.com/docs/login/bi/bi.md" target="_blank">**Naver Login Button Guide**</a> Ref. <br/>
`NaverLoginButton` & `NaverLogoutButton` Widgets extended by <a href="https://pub.dev/packages/picture_button" target="_blank">**PictureButton**</a>Widget. <br/>
(`PictureButton` was very smart widget. It could calculate image size)<br/>

<img src="https://github.com/user-attachments/assets/3e07ee87-1246-4172-9acc-9f668c9292f5" alt="NaverButton Resource Guide" width="300"><br/>
If you want `naverColor`, try it.
```dart
backgroundColor: Theme.of(context).naverColor,
```
<br/>

### NaverLoginButton
<img src="https://github.com/user-attachments/assets/a1274544-d5fa-40a3-b7f5-e78bcadaf589" alt="login" width="200" />

```dart
 NaverLoginButton(
    onPressed: (userProfile) {
      if (userProfile != null) {
        Log.d("Login Success! $userProfile");
      } else {
        Log.w("Login Failed..");
      }
    },
    style: NaverLoginButtonStyle(
        language: NaverButtonLanguage.english,
        mode: NaverButtonMode.green,
        type: NaverButtonType.rectangleBar
    ),
    width: 200,
  ),
```
|`NaverButtonLanguage`|Output|
|--------|------|
|`korean`|<p align="center"><img src="https://github.com/user-attachments/assets/573625bb-d869-440d-aa05-015db058ccde" alt="ko" width="200"></p>|
|`english`|<p align="center"><img src="https://github.com/user-attachments/assets/11e42f7f-4b9c-476b-8feb-c1dd538b9a11" alt="ko" width="200"></p>|


|`NaverButtonStyle`|`NaverButtonMode.green`|`NaverButtonMode.white`|`NaverButtonMode.dark`|
|------------------|-----------------------|------------------|-----------------------|
|`NaverButtonType.circleIcon`|<p align="center"><img src="https://github.com/user-attachments/assets/9211c72a-8d68-4328-ad48-99b78244d625" alt="circle" width="60"/></p>|<p align="center"><img src="https://github.com/user-attachments/assets/90a7da1a-1e85-491e-82b3-45a6e5ac927d" alt="circle" width="60" /></p>|<p align="center"><img src="https://github.com/user-attachments/assets/1fa3d1e8-38ed-4d83-b593-4a078d3de1c8" alt="circle" width="60"/></p>|
|`NaverButtonType.rectangleIcon`|<p align="center"><img src="https://github.com/user-attachments/assets/612dfcfb-a62a-4992-a62f-42583328e057" alt="rectangle" width="60"/></p>|<p align="center"><img src="https://github.com/user-attachments/assets/f183f041-095f-428d-9b88-d7dcbf333daf" alt="rectangle" width="60"/></p>|<p align="center"><img src="https://github.com/user-attachments/assets/686df457-d93c-4890-a45b-79016abe1bc6" alt="rectangle" width="60"/></p>|
|`NaverButtonType.rectangleBar`|<p align="center"><img src="https://github.com/user-attachments/assets/932e778a-a647-41c3-b6f7-791544f772f7" alt="rectangleBar" width="200" /></p>|<p align="center"><img src="https://github.com/user-attachments/assets/22ff9b07-f37a-46e6-b271-c0aaf79016f9" alt="rectangleBar" width="200" /></p>|<p align="center"><img src="https://github.com/user-attachments/assets/3e4e6ce4-3837-4985-b79c-de4593228c47" alt="rectangleBar" width="200" /></p>|
|`NaverButtonType.rectangleWithNaverBar`|<p align="center"><img src="https://github.com/user-attachments/assets/55e2c16e-a96c-4b8d-9ffe-03c32b9cf79c" alt="rectangleWithNaverBar" width="200" /></p>|<p align="center"><img src="https://github.com/user-attachments/assets/c0b15bf1-d8fb-4497-81e9-70fdc86fd615" alt="rectangleWithNaverBar" width="200" /></p>|<p align="center"><img src="https://github.com/user-attachments/assets/d07fac1b-865b-41d9-9c37-998d4077115c" alt="rectangleWithNaverBar" width="200" /></p>|

<p align="right"><a href="#getting-started">🔼</a></p>
<br/>

### NaverLogoutButton
<img src="https://github.com/user-attachments/assets/3512d0b9-f361-4897-8a8a-e94bca413cd0" alt="login" width="200" />

```dart
  NaverLogoutButton(
    onPressed: (isLogout) {
      if (isLogout) {
        Log.d("Logout Success!");
      } else {
        Log.w("Logout Failed..");
      }
    },
    style: NaverLogoutButtonStyle(
      language: NaverButtonLanguage.english,
      mode: NaverButtonMode.green
    ),
    width: 200,
  ),
```

|`NaverButtonStyle`|`NaverButtonMode.green`|`NaverButtonMode.white`|`NaverButtonMode.dark`|
|------------------|-----------------------|------------------|-----------------------|
|`NaverButtonLanguage.korean`|<p align="center"><img src="https://github.com/user-attachments/assets/99a133de-7927-4670-bf4e-7460e05f1576" alt="rectangleWithNaverBar" width="200" /></p>|<p align="center"><img src="https://github.com/user-attachments/assets/1d99ab93-537f-4511-9f30-b3f1980b28e5" alt="rectangleWithNaverBar" width="200" /></p>|<p align="center"><img src="https://github.com/user-attachments/assets/08608eda-1a93-4166-9ab4-e1b40842935a" alt="rectangleWithNaverBar" width="200" /></p>|
|`NaverButtonLanguage.english`|<p align="center"><img src="https://github.com/user-attachments/assets/1f327611-ade0-43ca-b8a2-2901b642888a" alt="rectangleWithNaverBar" width="200" /></p>|<p align="center"><img src="https://github.com/user-attachments/assets/c317f1dd-f9d7-49dd-bab4-64489ec96a5d" alt="rectangleWithNaverBar" width="200" /></p>|<p align="center"><img src="https://github.com/user-attachments/assets/1ca42f53-0610-4c30-a612-2a96ea9b50f6" alt="rectangleWithNaverBar" width="200" /></p>|

<p align="right"><a href="#getting-started">🔼</a></p>
<br/>
<br/>

## About
Thank you for using the NaverLoginSDK package. <br/>
I was genuinely happy while making this. Lastly, I will leave a few links to my humble activities.<br/><br/>
[Repository(GitHub)](https://github.com/kamchur)  <br/>

Thanks💙