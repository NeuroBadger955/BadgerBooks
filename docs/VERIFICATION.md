# Фактические проверки этапа 01

## 0.1.1+2 · 29 декабря 2026

[Исходники сборки](https://github.com/NeuroBadger955/BadgerBooks/commit/6f1a8d88b4ea5a79e3fc5ffc0b3a08a8f643f5f8) · [GitHub Actions № 52445009004](https://github.com/NeuroBadger955/BadgerBooks/actions/runs/52445009004) · [Android](https://github.com/NeuroBadger955/BadgerBooks/actions/runs/52445009004/job/162237051255) · [Windows](https://github.com/NeuroBadger955/BadgerBooks/actions/runs/52445009004/job/162237051337)

Оба задания завершились успешно. Команды Flutter выполнены на GitHub Actions с Flutter 3.50.4 и Dart 3.14.4. В локальной среде проверены файлы и архивы. Локальный Flutter не установлен.

| Проверка | Ubuntu 24.04 / Android | Windows Server 2025 x64 |
| --- | --- | --- |
| SHA-256 оригинала и генерация ресурсов | успешно | успешно |
| `flutter pub get --enforce-lockfile` и контроль pubspec.lock после сборки | без изменений | без изменений |
| `flutter analyze --no-pub` | 0 замечаний | 0 замечаний |
| `flutter test --no-pub` | 10 из 10 | 10 из 10 |
| `dart run tool/notices.dart` | 69 пакетов | 69 пакетов |
| Release | `flutter build apk --release` с BADGERBOOKS_INTERNAL=true | `flutter build windows --release` |
| Содержимое бинарника | Пиксели пяти PNG из APK совпадают с созданными иконками | Семь кадров в ресурсах EXE совпадают с ICO |
| Фактический запуск | APK установлен, UI Automator нашёл «Библиотека» на эмуляторе API 26 x86_64 | Окно Release открылось, отдельный интеграционный тест Debug прошёл, 1 из 1 |

Утверждённый WebP 1254 × 1254 сохранён побайтно. [Генератор](../tool/icons.dart) исключает внешнюю полупрозрачную сетку при создании иконок. Тесты проверили прозрачность углов, цвет страниц и закладки, сохранность внутренних пикселей и семь размеров ICO. Дополнительно проверен извлечённый из EXE кадр 256 × 256.

Внутренний APK подписан временным ключом и прошёл apksigner verify. Пакет com.neurobadger.badgerbooks.internal, versionCode 2, minSdk 26. Подтверждено отсутствие разрешения INTERNET. В APK присутствуют библиотеки arm64-v8a, armeabi-v7a и x86_64. Flutter сообщил о шрифте CupertinoIcons. Это предупреждение не касается иконок запуска, проверенных внутри APK и EXE.

### Дистрибутивы

Срок хранения архивов в Actions заканчивается 28 января 2027 года. Для обоих скачанных архивов локально подтверждены SHA-256 и целостность ZIP.

- [BadgerBooks-0.1.1-Android-internal.zip](https://github.com/NeuroBadger955/BadgerBooks/actions/runs/52445009004/artifacts/18111589736) — 27159210 байт. SHA-256 `4592c7c279989cb3fc53001ea39e24cdb130e524ccadc044bf5258ff0813df9c`.
- [BadgerBooks-0.1.1-Windows-x64.zip](https://github.com/NeuroBadger955/BadgerBooks/actions/runs/52445009004/artifacts/18111449678) — 13352326 байт. SHA-256 `b0b6d7f36a2c11b2a688fb66cecad2aa35b18fcdf2beac12dbb1ae11c864c466`.
- Извлечённый BadgerBooks-0.1.1-internal.apk — 57 385 391 байт. SHA-256 `5c4ebf286a65a61c05071a15df461fffdc2b436953bd096963a03282fd2a0538`.

### Что осталось проверить

Отображение ярлыка конкретной оболочкой Android, установка на физический ARM64-телефон, вид ярлыка и запуск на пользовательских Windows 10 и 11. Обновление поверх версии 0.1.0 не проверялось. Отладочные подписи сборок CI могут различаться.

## Архив проверок 0.1.0+1

28 декабря 2026 года. [Исходники сборки](https://github.com/NeuroBadger955/BadgerBooks/commit/99497efcb394649378051548c0fae14ac0a57e10) · [GitHub Actions № 52335028493](https://github.com/NeuroBadger955/BadgerBooks/actions/runs/52335028493) · [Android](https://github.com/NeuroBadger955/BadgerBooks/actions/runs/52335028493/job/161863700037) · [Windows](https://github.com/NeuroBadger955/BadgerBooks/actions/runs/52335028493/job/161863700554).

Оба задания завершились успешно. Внешняя рабочая среда для локальных команд не запустилась. Исходники внесены через GitHub, команды выполнены на хостах GitHub Actions. Дальнейшие изменения одних только документов не входят в идентификатор сборки.

### Проверенные архивы

Ссылки на ZIP из GitHub Actions требуют входа в GitHub. Срок хранения заканчивается 27 января 2027 года. Контрольные суммы относятся к архивам, значения получены из метаданных GitHub.

- [BadgerBooks-0.1.0-Android-internal.zip](https://github.com/NeuroBadger955/BadgerBooks/actions/runs/52335028493/artifacts/18066482384) — 27063199 байт. SHA-256 `d84618a97375aaa75033526df25ffcb1604be4333bb7f18bd759852b5ffef251`.
- [BadgerBooks-0.1.0-Windows-x64.zip](https://github.com/NeuroBadger955/BadgerBooks/actions/runs/52335028493/artifacts/18064504981) — 13241026 байт. SHA-256 `e5d478c575077b79b7291521c0ae9f037598df2471169fb4e3b316bc935692f2`.

В архиве Android находится BadgerBooks-0.1.0-internal.apk. Windows-клиент запускается файлом BadgerBooks.exe рядом с папкой data и DLL. В комплекте каждого клиента есть THIRD_PARTY_NOTICES.txt.

### Выполнено на двух хостах

| Команда | Ubuntu 24.04 x64 | Windows Server 2025 x64 |
| --- | --- | --- |
| `flutter --version` | 3.50.4 stable, Dart 3.14.4 | 3.50.4 stable, Dart 3.14.4 |
| `flutter pub get --enforce-lockfile` | успешно | успешно |
| `dart run tool/icons.dart --allow-placeholder` | временная B | временная B |
| `flutter analyze --no-pub` | 0 замечаний | 0 замечаний |
| `dart run tool/notices.dart` | 69 пакетов | 69 пакетов |
| `flutter test --no-pub` | 8 из 8 | 8 из 8 |
| `git diff --exit-code -- pubspec.lock` | без изменений | без изменений |

Один и тот же набор из восьми тестов прошёл на двух хостах. Он покрывает схему и лимит диагностики, восстановление с неизвестного маршрута, навигацию и локализацию, повтор после ошибки и отказ записи, структуру ICO, запись и повторное открытие SQLite, неизвестные значения настроек и отсутствие приватных данных в сообщении о сбое открытия.

### Android

- Команда `BADGERBOOKS_INTERNAL=true flutter build apk --release` создала APK, Flutter сообщил 57,3 МБ до упаковки. Внутренний пакет com.neurobadger.badgerbooks.internal, версия 0.1.0-internal, код 1. Временная подпись CI.
- `apksigner verify` завершился успешно. `aapt dump badging` подтвердил minSdk 26 и compileSdk 36. В `aapt dump permissions` нет android.permission.INTERNET.
- `bash tool/android_smoke.sh` установил этот APK через adb на эмулятор с Android 8.0, Google APIs, API 26, x86_64. Команда запуска вернула Status ok. UI Automator нашёл текст «Библиотека». Это проверяет переход через инициализацию хранилища до первого экрана.
- При сборке Flutter предупредил о шрифте CupertinoIcons. На целевых платформах интерфейс использует Material Icons. Инструменты эмулятора сообщили о различии версий XML Android SDK. Оба предупреждения остались в логе, установку и открытие они не остановили.

### Windows

- `flutter build windows --release` собрал x64 Release. PowerShell запустил BadgerBooks.exe и подтвердил заголовок окна BadgerBooks на Microsoft Windows NT 10.0.26100.0. По завершении проверки окно закрыто.
- `flutter test integration_test/app_test.dart -d windows` выполнил отдельный тест в Debug. Проверены открытие SQLite в каталоге поддержки приложения, библиотека, переход в настройки, наличие обоих языков и возврат. Результат — 1 из 1.
- Хост windows-2025 — серверное окружение CI. Запуск на клиентских Windows 10 и 11 этим не подтверждён.

### Предыдущие прогоны

[Первый прогон](https://github.com/NeuroBadger955/BadgerBooks/actions/runs/52333391722) подтвердил разрешение пакетов, из него получен pubspec.lock. В [первой нативной сборке](https://github.com/NeuroBadger955/BadgerBooks/actions/runs/52334058308) Android сохранил ссылку на integration_test после запуска с --no-pub, Windows-тест искал английскую подсказку Back на русском экране. Команды сборки теперь пересоздают список нативных плагинов, тест ищет BackButton. [Промежуточный запуск](https://github.com/NeuroBadger955/BadgerBooks/actions/runs/52334743059) отменён более новым коммитом. Актуальный полный прогон указан в начале документа.

### Не проверено

Физический Android ARM64, пользовательские Windows 10 и 11 x64 на чистой установке, перезапуск клиента после смены настроек, буфер обмена, внешний вид ярлыка на рабочем столе, офлайн-просмотр полного реестра лицензий и мониторинг сетевого трафика. Отсутствие разрешения INTERNET в Android подтверждено отдельно. Не выполнялась проверка публикации в магазинах или обновления под постоянными сертификатами.
