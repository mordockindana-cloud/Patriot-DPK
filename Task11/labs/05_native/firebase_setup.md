# Firebase: конфигурация нативных файлов (задание 39)

Плагины не подключены в `app/pubspec.yaml` намеренно: Firebase требует
реального проекта и увеличивает сборку. Ниже — то, что нужно сделать.

## Пакеты

```yaml
dependencies:
  firebase_core: ^4.0.0
  firebase_messaging: ^16.0.0
```

## Android

1. `google-services.json` положить в `android/app/`.
2. В `android/settings.gradle.kts`:

```kotlin
plugins {
    id("com.google.gms.google-services") version "4.4.2" apply false
}
```

3. В `android/app/build.gradle.kts`:

```kotlin
plugins {
    id("com.google.gms.google-services")
}
```

## iOS

1. `GoogleService-Info.plist` добавить в `ios/Runner/` через Xcode
   (не просто копированием — нужен target membership).
2. В `ios/Runner/Info.plist`:

```xml
<key>UIBackgroundModes</key>
<array>
  <string>remote-notification</string>
</array>
```

3. `AppDelegate.swift`: `FirebaseApp.configure()` до `GeneratedPluginRegistrant`.

## Проверка

```powershell
flutter pub get
flutter build apk --debug
```
