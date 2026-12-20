# Changelog
- [4.0.1](#4.0.1)
- [3.2.1](#3.2.1)
- [3.2.0](#3.2.0)
- [3.1.5](#3.1.5)
- [3.1.4](#3.1.4)
- [3.0.0](#3.0.0)

<hr/>

### 4.0.1
Sat Dec 20, 2026
* Migrate Android plugin to support AGP 9+ built-in Kotlin (remove `kotlin-android` plugin and migrate `kotlinOptions` to `kotlin.compilerOptions`)
* Migrate iOS plugin to Naver iOS Swift SDK `5.2.1` (`NidThirdPartyLogin`) and add Swift Package Manager (`Package.swift`) support alongside CocoaPods
* Remove `Alamofire` dependency on iOS by using `NidOAuth.shared.getUserProfile`
* **Breaking Change**: Require minimum Flutter SDK `>=3.44.0` (JDK `17+` for Android builds) and minimum iOS deployment target `15.0` (Xcode `16.0+`)

<br/>

### 3.2.1
Thu Feb 26, 2026
* Comment out `screenshots` in `pubspec.yaml` and update README descriptions

<br/>

### 3.2.0
Sat Feb 21, 2026
* Update login, logout function return value as asynchronous
* Fixed NaverLogin, Logout ButtonAsset Image use possible
* Update NaverLogin, Logout Button onPressed return NaverLoginProfile and isLogout boolean value

<br/>

### 3.1.5
Wed Oct 29, 2025
* Fixed iOS return error message after login(authenticate)

<br/>

### 3.1.4
Sun Oct 26, 2025
* Migrate Android-5.11.0
* Added logout callback listener
* Deprecated onError listener
* Changed type int -> String in onFailure

* Update the iOS version to match the changes made in Android 5.11.0

<br/>

### 3.0.0
Fri May 9, 2025
- Android release mode proguard setting

<br/>

---

[https://pub.dev/packages/naver_login_sdk/install](https://pub.dev/packages/naver_login_sdk/install)<br/>
[https://pub.dev/packages/naver_login_sdk#android](https://pub.dev/packages/naver_login_sdk#android)<br/>
