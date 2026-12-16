## 0.2.6

- Android: SIDSDK_CORE 1.10.0, SIDSDK_ELK 1.10.0
- iOS: SIDSDK 4.1.2 from GitVerse
- Dart: material_ui 1.14.0

## 0.2.5

- iOS: SIDSDK 4.1.1 from [GitVerse](https://gitverse.ru/sid_neon/SIDSDK) (SPM product `SIDSDKDynamic`)
- CocoaPods: downloads the official SIDSDK 4.1.1 xcframework from GitVerse; trunk still ends at 4.0.2

## 0.2.4

- Android: SIDSDK_CORE 1.9.0, SIDSDK_ELK 1.9.1
- Dart: material_ui 1.11.1

## 0.2.3

- Widgets use `package:material_ui/material_ui.dart`. Flutter 3.47 deprecated `package:flutter/material.dart`
- Minimum Dart 3.13 and Flutter 3.47

## 0.2.2

- Android: fragment-ktx 1.9.1, lifecycle-runtime-ktx 2.10.0
- Example: cupertino_icons 2.0.0, Android Gradle Plugin 9.3.1, Kotlin 2.4.20, Gradle 9.5.0
- Example migrated to the Flutter 3.50 template: Dart 3.14 and `material_ui`

## 0.2.1

- English `description` and `README.md` so pub.dev can score the package. Russian guide: `doc/README.ru.md`
- iOS Swift package moved to `ios/sber_id_sdk/Package.swift` for Swift Package Manager
- CocoaPods spec `ios/sber_id_sdk.podspec` reads sources from that directory. SceneDelegate still uses `import sber_id_sdk`

## 0.2.0

- Android: SIDSDK_CORE 1.8.0 и SIDSDK_ELK 1.8.0
- iOS: SIDSDK ~> 4.0.2, минимальная версия iOS 15.0
- iOS-модуль CocoaPods называется `sber_id_sdk`: в SceneDelegate нужен `import sber_id_sdk`
- Нативный iOS SDK 4 бросает ошибку из методов входа. `login()` в Dart по-прежнему возвращает `SBerIdAuthResponse` и не бросает исключение при отмене или ошибке входа
- Android: `takePendingAuthResult()` возвращает код, если активность пересоздалась во время входа
- Example и README: `FlutterFragmentActivity`, `<queries>` пакетов Сбера, SceneDelegate передаёт redirect в `SberIdPlugin.handleURL`, пример дожидается `takePendingAuthResult()`

## 0.1.0

First release prepared for pub.dev and GitHub.

- Sber ID login on iOS (SIDSDK ~> 1.7.4) and Android (SIDSDK_CORE 1.3.1, SIDSDK_ELK 1.3.1)
- PKCE: `authCode`, `state`, `nonce`, `codeVerifier`
- Login modes: standard, web, webView, autoAuth, seamless SSO
- Native button and ELK personal cabinet platform views
- Example app and OAuth backend notes in `doc/OAUTH_BACKEND.md`
- Pub package name: `sber_id_sdk` (`import 'package:sber_id_sdk/sber_id_sdk.dart'`)

## 0.0.1+2

### Dependencies
- Android: SIDSDK_CORE 1.3.1, SIDSDK_ELK 1.3.1 (ELK 1.3.2 требует CORE 1.3.2, пока не в Maven)
- Android: androidx fragment-ktx 1.8.8, lifecycle-runtime-ktx 2.9.2
- Dart: flutter_lints 6.0.0, plugin_platform_interface ^2.1.8
- iOS: SIDSDK ~> 1.7.4 (unchanged)

## 0.0.1+1

### Features
- iOS Sber ID authentication support with native SDK integration
- Automatic SDK optimization (dynamic/static linking detection)
- Check Sber ID mobile app installation status
- Support for both native app and web authentication flows
- Comprehensive iOS setup documentation with URL scheme configuration

### Improvements
- Updated to SIDSDKStatic 1.6.0 for better compatibility
- Smart linking mode detection for optimal performance
- Enhanced error handling and validation
- Complete example application with authentication flow

### Platform Support
- iOS 14.0+ with automatic linking mode compatibility
- Android support coming in future releases

## 0.0.1
* Initial release
* iOS Sber ID authentication support
* Check Sber ID app installation
* Web and native app authentication flows