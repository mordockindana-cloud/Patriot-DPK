# Тема 5. Нативные плагины: что меняется

## Android (Gradle, Kotlin DSL)

`android/app/build.gradle.kts`:

```kotlin
defaultConfig {
    minSdk = 23              // geolocator требует минимум 21, local_auth — 23
    targetSdk = flutter.targetSdkVersion
    multiDexEnabled = true   // > 64k методов при тяжёлых SDK
}
```

`android/settings.gradle.kts` — декларативный plugins DSL:

```kotlin
plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    id("com.android.application") version "9.3.1" apply false
    id("org.jetbrains.kotlin.android") version "2.4.20" apply false
}
```

`android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
<uses-permission android:name="android.permission.CAMERA"/>
```

## iOS (CocoaPods)

`ios/Podfile`:

```ruby
platform :ios, '13.0'
use_frameworks! :linkage => :static
```

`ios/Runner/Info.plist`:

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Показ координат на экране плагинов.</string>
<key>UIBackgroundModes</key>
<array><string>location</string></array>
```

## Guard по платформе

`app/lib/app/platform_info.dart`:

```dart
bool get isMobileNative =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);
```

`app/lib/screens/native_screen.dart` вызывает `Geolocator` только если
`isMobileNative == true`, иначе показывает текст. Это позволяет собрать
проект под Web без падения.

## Проверка

| Команда | Результат в этом окружении |
|---|---|
| `flutter build web` | ok, плагин не ломает сборку |
| `flutter build apk --debug` | не проверено: нет Android cmdline-tools |

## Очистка CocoaPods (только macOS)

```bash
ci/scripts/ios_reset_pods.sh
```
