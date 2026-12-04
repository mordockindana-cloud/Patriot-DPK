# Результат воспроизведения конфликта

## 1. `broken/` — конфликт

Команда: `dart pub get`
Код возврата: **1**

```text
Resolving dependencies...
Because every version of pkg_new from path depends on intl ^0.19.0 and every
version of pkg_old from path depends on intl ^0.18.0, pkg_new from path is
incompatible with pkg_old from path.
So, because case_intl depends on both pkg_old from path and pkg_new from path,
version solving failed.
```

## 2. `fixed/` — `dependency_overrides`

```yaml
dependency_overrides:
  intl: ^0.19.0
```

Команда: `dart pub get`
Код возврата: **0**

```text
Resolving dependencies...
Downloading packages...
+ clock 1.1.3
! intl 0.19.0 (overridden) (0.20.3 available)
+ meta 1.19.0
+ path 1.9.1
+ pkg_new 0.0.0 from path ..\fixtures\pkg_new
+ pkg_old 0.0.0 from path ..\fixtures\pkg_old
Changed 5 dependencies!
1 package has newer versions incompatible with dependency constraints.
```

## Что доказывает лог

- Символ `!` и пометка `(overridden)` — версия навязана, а не выбрана алгоритмом.
- `intl 0.19.0` установлен, хотя `pkg_old` требовал `^0.18.0`.
  Это ровно тот риск, о котором предупреждает документация: ограничение
  одного пакета нарушено, API может не совпасть.
- `0.20.3 available` — версия выше разрешённой, но overrides её не пускает.

Полные логи: `broken.log`, `fixed.log`.
