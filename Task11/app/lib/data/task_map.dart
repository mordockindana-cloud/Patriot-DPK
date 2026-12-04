enum TaskStatus { done, artifact, doc, blocked }

class TaskEntry {
  const TaskEntry(this.number, this.title, this.artifact, this.status);

  final int number;
  final String title;
  final String artifact;
  final TaskStatus status;
}

class TaskBlock {
  const TaskBlock(this.title, this.tasks);

  final String title;
  final List<TaskEntry> tasks;
}

const taskBlocks = <TaskBlock>[
  TaskBlock('Блок 1. Версии и конфликты', [
    TaskEntry(1, 'Конфликт intl 0.18 / 0.19', 'labs/cases/case_intl', TaskStatus.done),
    TaskEntry(2, 'Пре-релиз 9.0.0-alpha.1', 'labs/01_semver/prerelease.yaml', TaskStatus.doc),
    TaskEntry(3, 'Аудит уязвимостей', 'docs/SECURITY.md', TaskStatus.doc),
    TaskEntry(4, 'Откат dio на минор', 'labs/cases/downgrade', TaskStatus.done),
    TaskEntry(5, '--enforce-lockfile в CI', 'ci/workflows/ci.yml', TaskStatus.artifact),
    TaskEntry(6, 'Поиск дублей http/dio', 'docs/SECURITY.md', TaskStatus.doc),
    TaskEntry(7, 'Проверка null-safety', 'docs/SECURITY.md', TaskStatus.doc),
    TaskEntry(8, 'Секция platforms', 'labs/01_semver/platforms.yaml', TaskStatus.doc),
    TaskEntry(9, '--analyze-size', 'docs/TASKS_MAP.md', TaskStatus.blocked),
    TaskEntry(10, 'Адаптер shared_preferences', 'app/lib/data/settings_service.dart', TaskStatus.artifact),
  ]),
  TaskBlock('Блок 2. Монорепозиторий и Git', [
    TaskEntry(11, 'Монорепозиторий app/ + packages/', 'app/, packages/*', TaskStatus.done),
    TaskEntry(12, 'ui_kit зависит от core_utils', 'packages/ui_kit/pubspec.yaml', TaskStatus.done),
    TaskEntry(13, 'Git-пакет по SSH', 'labs/02_sources/monorepo_git.yaml', TaskStatus.doc),
    TaskEntry(14, 'Melos bootstrap', 'melos.yaml', TaskStatus.done),
    TaskEntry(15, 'publish --dry-run', 'packages/internal_widgets', TaskStatus.done),
    TaskEntry(16, '.pubignore', 'packages/core_utils/.pubignore', TaskStatus.artifact),
    TaskEntry(17, 'README / CHANGELOG / LICENSE', 'packages/*', TaskStatus.artifact),
    TaskEntry(18, 'Скрипт подъёма версий', 'ci/scripts/bump_all_versions.ps1', TaskStatus.artifact),
    TaskEntry(19, 'example/ у пакета', 'packages/internal_widgets/example', TaskStatus.artifact),
    TaskEntry(20, 'Конфликт двух Git-ref', 'labs/cases/git_conflict', TaskStatus.done),
  ]),
  TaskBlock('Блок 3. Кодогенерация', [
    TaskEntry(21, 'Freezed-модель', 'app/lib/models/user.freezed.dart', TaskStatus.done),
    TaskEntry(22, 'auto_route', 'labs/cases/codegen_stack/lib/app_router.gr.dart', TaskStatus.done),
    TaskEntry(23, 'flutter_gen', 'labs/cases/codegen_stack/lib/gen/assets.gen.dart', TaskStatus.done),
    TaskEntry(24, 'generate_for в build.yaml', 'app/build.yaml', TaskStatus.done),
    TaskEntry(25, 'Retrofit', 'labs/cases/codegen_stack/lib/api.g.dart', TaskStatus.done),
    TaskEntry(26, 'injectable', 'labs/cases/codegen_stack/lib/injection.config.dart', TaskStatus.done),
    TaskEntry(27, 'Drift', 'labs/cases/codegen_stack/lib/database.g.dart', TaskStatus.done),
    TaskEntry(28, 'Замеры генерации', 'labs/04_codegen/README.md', TaskStatus.done),
    TaskEntry(29, 'Конфликт *.g.dart при merge', 'labs/04_codegen/README.md', TaskStatus.doc),
    TaskEntry(30, 'Проверка генерации в PR', 'ci/scripts/check_generated.ps1', TaskStatus.done),
  ]),
  TaskBlock('Блок 4. Нативные плагины', [
    TaskEntry(31, 'checkDebugAarMetadata', 'labs/05_native/README.md', TaskStatus.doc),
    TaskEntry(32, 'MultiDex', 'app/android/app/build.gradle.kts', TaskStatus.artifact),
    TaskEntry(33, 'Сброс CocoaPods', 'ci/scripts/ios_reset_pods.sh', TaskStatus.artifact),
    TaskEntry(34, 'Ключи Google Maps', 'labs/05_native/maps_keys.md', TaskStatus.doc),
    TaskEntry(35, 'Версия Kotlin', 'app/android/settings.gradle.kts', TaskStatus.artifact),
    TaskEntry(36, 'Static frameworks', 'app/ios/Podfile', TaskStatus.artifact),
    TaskEntry(37, 'UIBackgroundModes', 'app/ios/Runner/Info.plist', TaskStatus.artifact),
    TaskEntry(38, 'kIsWeb guard', 'app/lib/app/platform_info.dart', TaskStatus.done),
    TaskEntry(39, 'Firebase', 'labs/05_native/firebase_setup.md', TaskStatus.doc),
    TaskEntry(40, 'Gradle Plugins DSL', 'app/android/settings.gradle.kts', TaskStatus.artifact),
  ]),
  TaskBlock('Блок 5. Безопасность, лицензии, CI', [
    TaskEntry(41, 'showLicensePage + LicenseRegistry', 'app/lib/screens/licenses_screen.dart', TaskStatus.done),
    TaskEntry(42, 'flutter_oss_licenses', 'docs/oss_licenses.json', TaskStatus.done),
    TaskEntry(43, 'Проверка GPL', 'docs/LICENSES.md', TaskStatus.doc),
    TaskEntry(44, 'Кэш ~/.pub-cache в Actions', 'ci/workflows/ci.yml', TaskStatus.artifact),
    TaskEntry(45, 'PUB_TOKEN в headless', 'docs/SECURITY.md', TaskStatus.doc),
    TaskEntry(46, 'Typosquatting', 'docs/SECURITY.md', TaskStatus.doc),
    TaskEntry(47, 'pub get --offline', 'проверено на app', TaskStatus.done),
    TaskEntry(48, '--mode=null-safety', 'docs/SECURITY.md', TaskStatus.doc),
    TaskEntry(49, 'Dependabot', 'ci/dependabot.yml', TaskStatus.artifact),
    TaskEntry(50, 'Стресс-тест зависимостей', 'README.md', TaskStatus.done),
  ]),
];

List<TaskEntry> get allTasks => [for (final block in taskBlocks) ...block.tasks];

int countByStatus(TaskStatus status) =>
    allTasks.where((task) => task.status == status).length;
