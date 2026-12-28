# BadgerBooks

Нативные клиенты NeuroBadger для Android 8+ и Windows 10/11 x64. **Этап 01 · 0.1.0+1 · внутренняя сборка.**

При старте открывается пустая библиотека. В настройках можно выбрать русский или английский язык, светлое, тёмное или системное оформление. Настройки сохраняются локально. Журнал диагностики копируется только по команде пользователя. Регистрация, реклама и сетевые обращения не предусмотрены.

Импорт и чтение книг ещё не реализованы. Значок с буквой B временный. Этап 02 не начат.

## Установка и сборка

Внутренние сборки от 28 декабря 2026 года доступны до 27 января 2027 года.

- [BadgerBooks-0.1.0-Android-internal.zip](https://github.com/NeuroBadger955/BadgerBooks/actions/runs/52335028493/artifacts/18066482384)
- [BadgerBooks-0.1.0-Windows-x64.zip](https://github.com/NeuroBadger955/BadgerBooks/actions/runs/52335028493/artifacts/18064504981)

В [GitHub Actions](https://github.com/NeuroBadger955/BadgerBooks/actions/workflows/ci.yml) откройте успешный запуск и его раздел Artifacts. Для скачивания требуется вход в GitHub. На Android извлеките внутренний APK из архива. Подпись тестовая и может меняться между сборками. На Windows распакуйте весь архив перед запуском BadgerBooks.exe.

Для разработки установите Flutter 3.50.4 с Dart 3.14.4 и платформенные инструменты из [инструкции](docs/BUILD.md).

```sh
flutter pub get --enforce-lockfile
dart run tool/icons.dart --allow-placeholder
flutter analyze
flutter test
flutter devices
```

Запуск на выбранной платформе выполняется командой `flutter run -d <device-id>`. Установка SDK и зависимостей на сборочной машине требует доступа к сети.

## Состояние проекта

- [Матрица функций](docs/FEATURE_MATRIX.md) и [результаты проверок](docs/VERIFICATION.md)
- [Архитектура](docs/ARCHITECTURE.md) и [дорожная карта](docs/ROADMAP.md)
- [Условия распространения сторонних компонентов](docs/THIRD_PARTY_LICENSES.md)
- [Правила для разработчиков](AGENTS.md) и [история изменений](CHANGELOG.md)
