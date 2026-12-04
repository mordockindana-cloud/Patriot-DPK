# Google Maps: ключи и разрешения (задание 34)

## Android

`android/app/src/main/AndroidManifest.xml`, внутри `<application>`:

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="${MAPS_API_KEY}"/>
```

Значение приходит из `android/local.properties`:

```properties
MAPS_API_KEY=AIza...
```

`local.properties` в `.gitignore` — ключ не попадает в репозиторий.

## iOS

`ios/Runner/AppDelegate.swift`:

```swift
import GoogleMaps

GMSServices.provideAPIKey("AIza...")
```

`ios/Runner/Info.plist`:

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Показ карты рядом с вами.</string>
```

## Проверка утечки ключа

```powershell
git log -p -- android/local.properties
```

Если файл когда-то коммитился — ключ уже в истории, его нужно отозвать
в Google Cloud Console, а не просто удалить файл.
