# Сборка BadgerBooks 0.1.1+2

## Инструменты

- [Flutter stable 3.50.4](https://docs.flutter.dev/install/archive) с Dart 3.14.4, ревизия `fd84ba6db81a704a5cc59ea539c3ecc244c930b3`. Закреплены в .fvmrc, pubspec.yaml и CI. При использовании обычного Flutter сверить версию вручную. Зависимости зафиксированы в pubspec.lock.
- Android SDK platform 36, Build Tools 36.0.0, NDK 28.2.13676358, JDK 17. Gradle 9.5.0, AGP 9.3.1, KGP 2.4.20. См. [инструменты Flutter](https://github.com/flutter/flutter/blob/3.50.4/packages/flutter_tools/lib/src/android/gradle_utils.dart) и [ограничения AGP](https://developer.android.com/build/releases/agp-9-3-0-release-notes).
- Min SDK 26, Android 8.0. Compile SDK и target SDK — 36. [Flutter](https://docs.flutter.dev/reference/supported-platforms) и [path_provider](https://pub.dev/packages/path_provider) допускают API 24. Повышать предложенный минимум не требуется.
- Для Windows нужен хост Windows x64, [Visual Studio с Desktop development with C++](https://docs.flutter.dev/platform-integration/windows/setup), Windows SDK, CMake и поддержка символьных ссылок. Целевые ОС — Windows 10 и 11 x64. На Linux клиент Windows не собирается.
- Сеть нужна на сборочной машине для загрузки SDK, Maven, пакетов pub и нативных библиотек SQLite. Установленному приложению сеть не нужна.

## Подготовка

Выполнить из корня клона. Не запускать flutter create поверх репозитория.

```sh
flutter --version
flutter doctor -v
flutter pub get --enforce-lockfile
dart run tool/icons.dart
flutter analyze --no-pub
flutter test --no-pub
dart run tool/notices.dart
```

Не добавлять `--no-pub` к release-сборке после тестов. Flutter 3.50.4 должен заново сформировать список нативных плагинов для режима release, исключив integration_test. После сборки выполнить `git diff --exit-code -- pubspec.lock`.

Команда icons обязательна до первого запуска и после свежего клонирования. Она создаёт пять PNG для Android и ICO с семью размерами для Windows из [утверждённого WebP](../assets/branding/README.md). При отсутствии оригинала генерация завершается ошибкой.

## Android

Проверить компоненты SDK и условия лицензий командой `flutter doctor --android-licenses`. Для разработки — `flutter devices`, затем `flutter run -d <device-id>`. На тестовом эмуляторе можно выполнить `flutter test integration_test/app_test.dart -d <device-id>`.

Внутренний APK (PowerShell в корне проекта)

```powershell
$env:BADGERBOOKS_INTERNAL = 'true'
try {
  flutter build apk --release
} finally {
  Remove-Item Env:BADGERBOOKS_INTERNAL
}
```

В Bash используется `BADGERBOOKS_INTERNAL=true flutter build apk --release`. Выход — `build/app/outputs/flutter-apk/app-release.apk`. Установка через `adb install build/app/outputs/flutter-apk/app-release.apk` или системный установщик. Внутренний идентификатор `com.neurobadger.badgerbooks.internal`, подпись отладочным ключом машины сборки. Разные запуски CI могут использовать разные ключи. Для такого APK обновление поверх предыдущей установки не гарантируется. Удаление прежнего приложения удаляет локальные настройки.

У производственной версии отдельный пакет `com.neurobadger.badgerbooks`. Для неё отключить BADGERBOOKS_INTERNAL, передать через защищённое окружение BADGERBOOKS_STORE_FILE (абсолютный путь вне репозитория), BADGERBOOKS_STORE_PASSWORD, BADGERBOOKS_KEY_ALIAS и BADGERBOOKS_KEY_PASSWORD. Затем `flutter build apk --release` и `apksigner verify` для фактического файла. Без ключа обычная release-конфигурация не подставляет отладочный сертификат. Производственные ключи не создавались.

## Windows x64

```powershell
flutter run -d windows
flutter build windows --release
flutter test integration_test/app_test.dart -d windows
```

Распаковать всю папку `build/windows/x64/runner/Release` и запускать `BadgerBooks.exe` вместе с DLL и каталогом data. На чистой системе может потребоваться [Microsoft Visual C++ Redistributable x64](https://learn.microsoft.com/cpp/windows/latest-supported-vc-redist). Внутренняя сборка без Authenticode. Самостоятельная доставка EXE без остальных файлов не поддерживается.

## Проверка встроенных иконок

После сборки на Linux с Android SDK и unzip получить сведения об APK и сравнить пиксели пяти иконок с PNG из проекта.

```bash
apk=build/app/outputs/flutter-apk/app-release.apk
"$ANDROID_HOME/build-tools/36.0.0/aapt" dump badging "$apk" > build/badging.txt
dart run tool/verify_apk_icons.dart "$apk" build/badging.txt
```

После сборки на Windows команда `python tool/verify_windows_icon.py build/windows/x64/runner/Release/BadgerBooks.exe` проверяет семь ресурсов EXE. Требуется Python 3 без дополнительных пакетов. Скрипт читает таблицу ресурсов файла без запуска кода приложения.

## CI

[GitHub Actions](https://github.com/NeuroBadger955/BadgerBooks/actions/workflows/ci.yml) получает только чтение содержимого репозитория. Задания работают на ubuntu-24.04 и windows-2025. Для push только документации пересборка не выполняется. Каждый архив хранится в Actions 30 дней. Установить APK и проверить открытие библиотеки на эмуляторе API 26 позволяет `bash tool/android_smoke.sh`. Нативный тест Windows открывает каталог хранения и БД, проверяет настройки и возврат. Успех задания Windows Server не заменяет проверку на Windows 10 и Windows 11.

Шаги выше — инструкции воспроизведения. Фактические результаты указаны в [журнале проверок](VERIFICATION.md). Статусы функций ведутся [отдельно](FEATURE_MATRIX.md).
