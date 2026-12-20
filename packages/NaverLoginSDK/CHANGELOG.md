## 4.0.1
* Migrate Android plugin to support AGP 9+ built-in Kotlin (remove `kotlin-android` plugin and migrate `kotlinOptions` to `kotlin.compilerOptions`)
* Migrate iOS plugin to Naver iOS Swift SDK `5.2.1` (`NidThirdPartyLogin`) and add Swift Package Manager (`Package.swift`) support alongside CocoaPods
* Remove `Alamofire` dependency on iOS by using `NidOAuth.shared.getUserProfile`
* **Breaking Change**: Require minimum Flutter SDK `>=3.44.0` (JDK `17+` for Android builds) and minimum iOS deployment target `15.0` (Xcode `16.0+`)
* Update example app Android (AGP 9.1.0 / Gradle 9.3.1 / built-in Kotlin) and iOS (iOS 15.0 / UIScene) configurations

## 3.2.1
* Comment out `screenshots` in `pubspec.yaml` and update README descriptions

## 3.2.0
* Update login, logout function return value as asynchronous
* Fixed NaverLogin, Logout ButtonAsset Image use possible
* Update NaverLogin, Logout Button onPressed return NaverLoginProfile and isLogout boolean value

## 3.1.7
* Fixed AOS Profile parsing parameter names(birthday, birthyear)

## 3.1.6
* Add AOS NaverActivity Bridge's intent task

## 3.1.5
* Fixed iOS return cancel alert after login(authenticate)

## 3.1.4
* Fixed iOS onFailure return type by Android-5.11.0

## 3.1.3
* Migrate Android-5.11.0
* Added logout callback listener
* Deprecated onError listener
* Changed type int -> String in onFailure 

## 3.0.2
* Fixed login functions can asynchronous state(iOS).

## 3.0.1
* Fixed login functions can asynchronous state.

## 3.0.0
* Fixed android release mode proguard contents.

## 2.3.0
* Fixed profile parsing.

## 2.2.0
* Android changed web login possible.

## 2.1.0
* iOS changed web login possible.

## 2.0.0
* iOS return interface listener thread changed background to main. 

## 1.0.9
* Fixed EventSink null check

## 1.0.8
* Fixed NaverApp not installed return message(iOS)

## 1.0.7
* Changed `NaverButtonWidget`s default properties. 
* Fixed Event arguments codes.

## 1.0.6
* Fixed Closure Error.

## 1.0.5
* Mod changed NaverApp not installed return message.


## 1.0.4
* Add return NAVER APP not installed message when execute `authenticate` fucntion.

## 1.0.3
* Fix lints version 

## 1.0.2
* Mod Button Widgets borderRadiusInk default value.
* Added Color property `naverColor`(function type) in ThemeData.

## 1.0.1
* Added Login/Logout Button Widgets.
* Stable.

## 0.0.9
* Mod Wrapped Future to void functions.

## 0.0.8
* Mod Changed CallbackEvents only `onSuccess` function had `required` among parameters.

## 0.0.7
* Mod OAuthCallback parameters changed `required`.

## 0.0.6
* Added describe for iOS AppDelegate's open-url override function.

## 0.0.5
* Added describe proguard-rule.
* Added Youtube describe video link.

## 0.0.4
* Debugging execute other iOS app. 

## 0.0.3
* Debugging iOS authenticate.

## 0.0.2
* Debugging iOS open-url bug.

## 0.0.1
* Test Demo release.
