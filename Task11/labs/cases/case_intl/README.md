# case_intl: конфликт транзитивных зависимостей

Два локальных пакета требуют разные мажорные ветки `intl`:

- `fixtures/pkg_old` → `intl: ^0.18.0`
- `fixtures/pkg_new` → `intl: ^0.19.0`

## Шаг 1. Получить ошибку

```powershell
cd broken
dart pub get
```

Ожидаемый результат: `Because pkg_old depends on intl ^0.18.0 and pkg_new depends
on intl ^0.19.0, version solving failed.`

## Шаг 2. Снять конфликт

```powershell
cd ..\fixed
dart pub get
```

`dependency_overrides` принудительно ставит `intl ^0.19.0` для всего графа.

## Цена решения

`pkg_old` писался под API 0.18. Если в 0.19 метод изменился, приложение
скомпилируется, но упадёт в рантайме. Поэтому overrides — временная мера:
дальше нужно обновить `pkg_old` или заменить его.

Реальный лог обоих запусков — в `RESULT.md`.
