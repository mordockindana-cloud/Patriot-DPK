# pub upgrade против pub downgrade

Ограничение в `pubspec.yaml`:

```yaml
dio: ">=5.0.0 <6.0.0"
```

| Команда | Версия `dio` в `pubspec.lock` |
|---|---|
| `dart pub upgrade` | **5.11.1** (максимум в диапазоне) |
| `dart pub downgrade` | **5.0.0** (минимум в диапазоне) |

Вывод команд:

```text
> dart pub upgrade
Changed 14 dependencies!

> dart pub downgrade
Changed 14 dependencies!
```

Вывод: `upgrade` и `downgrade` двигают lock в разные концы одного и того же
диапазона. Ни один из них не выходит за границы `pubspec.yaml` — для этого
нужен `upgrade --major-versions`, который правит сам манифест.

Практический смысл `downgrade`: проверить, что пакет действительно работает
на нижней границе заявленной совместимости (так ловятся случайные
использования API из свежих минорных версий).
