# Конфликт двух Git-ref одного репозитория

Два локальных модуля тянут один пакет `remote_analytics` из одного репозитория,
но по разным ref:

- `fixtures/v1_dep` → `ref: v1.0.0`
- `fixtures/branch_dep` → `ref: feature/dark-theme`

## 1. Ошибка

`dart pub get` в корне кейса:

```text
Resolving dependencies...
Because every version of branch_dep from path depends on remote_analytics from
git D:\lab_git_pkg.git at feature/dark-theme and every version of v1_dep from
path depends on remote_analytics from git D:\lab_git_pkg.git at v1.0.0,
branch_dep from path is incompatible with v1_dep from path.
So, because git_conflict depends on both v1_dep from path and branch_dep from
path, version solving failed.
```

Ключевое: Pub считает источником не «репозиторий», а «репозиторий + ref».
Два разных ref — два разных источника, они не могут существовать одновременно.

## 2. Решение через `dependency_overrides`

`fixed/pubspec.yaml`:

```yaml
dependency_overrides:
  remote_analytics:
    git:
      url: file:///D:/lab_git_pkg.git
      ref: v1.0.0
```

`dart pub get`:

```text
Resolving dependencies...
+ branch_dep 0.0.0 from path ..\fixtures\branch_dep
! remote_analytics 1.0.0 from git D:\lab_git_pkg.git at 695640 (overridden)
+ v1_dep 0.0.0 from path ..\fixtures\v1_dep
Changed 2 dependencies!
```

## 3. Цена

`branch_dep` рассчитывал на код из `feature/dark-theme`, а получил `v1.0.0`.
Компиляция может пройти, поведение — измениться. Правильное решение:
свести оба модуля на один ref (например, влить ветку в `main` и поставить тег),
а override использовать только как временную заморозку.
