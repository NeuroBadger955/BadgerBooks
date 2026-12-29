# Зависимости и распространение

Срез от 29 декабря 2026 года для BadgerBooks 0.1.1+2. Основание — [pubspec.lock](../pubspec.lock), лицензии пакетов pub.dev и условия поставщиков. Для прямых зависимостей доступны обе целевые ОС. Из платформенных пакетов path_provider в сборку каждой ОС включается соответствующая реализация.

## Состав и обязанности

- [Flutter 3.50.4](licenses/Flutter.txt) и [Dart 3.14.4](licenses/Dart.txt) используют BSD-3-Clause. Шаблоны Android и Windows взяты из этого выпуска Flutter. Восемь позиций из SDK в lock-файле привязаны к версии SDK. Состав движка и шрифтов учитывается отдельно через [реестр лицензий Flutter](https://docs.flutter.dev/resources/faq#how-can-i-determine-the-licenses-my-flutter-application-needs-to-show).
- [BSD-3-Clause](https://opensource.org/license/bsd-3-clause) требует сохранить уведомления об авторских правах, условия и отказ от гарантий. Не использовать имена авторов для продвижения без разрешения. [MIT](https://opensource.org/license/mit) требует передавать уведомление об авторских правах и текст разрешения.
- Для [Apache-2.0](https://www.apache.org/licenses/LICENSE-2.0) передавать лицензию, сохранять применимые уведомления, включая NOTICE при наличии, отмечать изменения в изменённых исходных файлах. Товарные знаки отдельно не лицензируются.
- [SQLite](https://sqlite.org/copyright.html) опубликована как public domain. [Dart-обёртка sqlite3](https://pub.dev/packages/sqlite3) имеет лицензию MIT. [Drift native](https://drift.simonbinder.eu/platforms/vm/) использует сборочные hooks. Поддерживаются Android и Windows. Не подключены SQLCipher, Android-only движок или отдельный sqlite3_flutter_libs.
- [Android SDK](https://developer.android.com/studio/terms), Java, Gradle, AGP, Kotlin, Visual Studio и CMake — инструменты сборки. Не поставлять сами SDK с книгочиталкой. У Android-компонентов, вошедших в APK, проверять LICENSE/NOTICE по дереву Gradle. Для Windows учитывать [условия распространения библиотек Microsoft](https://learn.microsoft.com/cpp/windows/redistributing-visual-cpp-files). Внешний установщик Visual C++ Redistributable здесь не распространяется.
- Утверждённую иконку BadgerBooks предоставил владелец проекта. Файл [approved.webp](../assets/branding/approved.webp) не входит в лицензии сторонних пакетов. Книжные тексты и ассеты ReadEra не включены. Лицензия на исходники самого BadgerBooks владельцем не указана.

## Контроль комплекта

В приложении доступен маршрут «Настройки → Лицензии» через showLicensePage. Для сопровождающего файла команда `dart run tool/notices.dart` читает LICENSE, LICENCE, COPYING и NOTICE в корне разрешённых пакетов и создаёт `build/THIRD_PARTY_NOTICES.txt`. Сборка останавливается при пропущенном пакете. Список включает также инструментальные зависимости, которые могут не входить в бинарник.

Перед публичным выпуском повторно проверить фактическое содержимое обоих дистрибутивов, Native Assets, шрифты, включённые DLL, метаданные Gradle, право на распространение оригинала иконки и доступность уведомлений без сети. Сводка pub.dev не заменяет полные тексты и аудит конечных бинарников.

## Реестр pub.dev

Всего 69 пакетов с pub.dev. В манифестах указаны BSD-3-Clause для 55, MIT для 10 и Apache-2.0 для 4. Ссылка каждого пакета ведёт к лицензии закреплённой версии.

| Пакет | Версия | Лицензия | Зависимость |
| --- | --- | --- | --- |
| [archive](https://pub.dev/packages/archive/versions/4.8.3/license) | 4.8.3 | MIT | транзитивная |
| [args](https://pub.dev/packages/args/versions/2.7.0/license) | 2.7.0 | BSD-3-Clause | транзитивная |
| [async](https://pub.dev/packages/async/versions/2.13.1/license) | 2.13.1 | BSD-3-Clause | транзитивная |
| [boolean_selector](https://pub.dev/packages/boolean_selector/versions/2.1.2/license) | 2.1.2 | BSD-3-Clause | транзитивная |
| [characters](https://pub.dev/packages/characters/versions/1.4.1/license) | 1.4.1 | BSD-3-Clause | транзитивная |
| [cli_util](https://pub.dev/packages/cli_util/versions/0.6.2/license) | 0.6.2 | BSD-3-Clause | транзитивная |
| [clock](https://pub.dev/packages/clock/versions/1.1.3/license) | 1.1.3 | Apache-2.0 | транзитивная |
| [code_assets](https://pub.dev/packages/code_assets/versions/2.2.0/license) | 2.2.0 | BSD-3-Clause | транзитивная |
| [collection](https://pub.dev/packages/collection/versions/1.19.1/license) | 1.19.1 | BSD-3-Clause | транзитивная |
| [convert](https://pub.dev/packages/convert/versions/3.1.2/license) | 3.1.2 | BSD-3-Clause | транзитивная |
| [crypto](https://pub.dev/packages/crypto/versions/3.0.8/license) | 3.0.8 | BSD-3-Clause | транзитивная |
| [cupertino_ui](https://pub.dev/packages/cupertino_ui/versions/1.1.8/license) | 1.1.8 | BSD-3-Clause | транзитивная |
| [drift](https://pub.dev/packages/drift/versions/2.36.0/license) | 2.36.0 | MIT | прямая |
| [fake_async](https://pub.dev/packages/fake_async/versions/1.3.3/license) | 1.3.3 | Apache-2.0 | транзитивная |
| [ffi](https://pub.dev/packages/ffi/versions/2.2.0/license) | 2.2.0 | BSD-3-Clause | транзитивная |
| [file](https://pub.dev/packages/file/versions/7.0.1/license) | 7.0.1 | BSD-3-Clause | транзитивная |
| [fixnum](https://pub.dev/packages/fixnum/versions/1.1.1/license) | 1.1.1 | BSD-3-Clause | транзитивная |
| [flutter_riverpod](https://pub.dev/packages/flutter_riverpod/versions/3.5.0/license) | 3.5.0 | MIT | прямая |
| [glob](https://pub.dev/packages/glob/versions/2.2.0/license) | 2.2.0 | BSD-3-Clause | транзитивная |
| [go_router](https://pub.dev/packages/go_router/versions/18.2.1/license) | 18.2.1 | BSD-3-Clause | прямая |
| [hooks](https://pub.dev/packages/hooks/versions/2.2.0/license) | 2.2.0 | BSD-3-Clause | транзитивная |
| [image](https://pub.dev/packages/image/versions/4.15.1/license) | 4.15.1 | MIT | инструменты |
| [intl](https://pub.dev/packages/intl/versions/0.20.3/license) | 0.20.3 | BSD-3-Clause | транзитивная |
| [jni](https://pub.dev/packages/jni/versions/1.3.0/license) | 1.3.0 | BSD-3-Clause | транзитивная |
| [jni_flutter](https://pub.dev/packages/jni_flutter/versions/1.1.1/license) | 1.1.1 | BSD-3-Clause | транзитивная |
| [jni_util](https://pub.dev/packages/jni_util/versions/1.0.1/license) | 1.0.1 | BSD-3-Clause | транзитивная |
| [leak_tracker](https://pub.dev/packages/leak_tracker/versions/11.0.2/license) | 11.0.2 | BSD-3-Clause | транзитивная |
| [leak_tracker_flutter_testing](https://pub.dev/packages/leak_tracker_flutter_testing/versions/3.0.10/license) | 3.0.10 | BSD-3-Clause | транзитивная |
| [leak_tracker_testing](https://pub.dev/packages/leak_tracker_testing/versions/3.0.2/license) | 3.0.2 | BSD-3-Clause | транзитивная |
| [listen](https://pub.dev/packages/listen/versions/1.0.1/license) | 1.0.1 | BSD-3-Clause | транзитивная |
| [logging](https://pub.dev/packages/logging/versions/1.3.0/license) | 1.3.0 | BSD-3-Clause | транзитивная |
| [matcher](https://pub.dev/packages/matcher/versions/0.12.20/license) | 0.12.20 | BSD-3-Clause | транзитивная |
| [material_color_utilities](https://pub.dev/packages/material_color_utilities/versions/0.13.0/license) | 0.13.0 | Apache-2.0 | транзитивная |
| [material_ui](https://pub.dev/packages/material_ui/versions/1.14.0/license) | 1.14.0 | BSD-3-Clause | прямая |
| [meta](https://pub.dev/packages/meta/versions/1.19.0/license) | 1.19.0 | BSD-3-Clause | транзитивная |
| [native_toolchain_c](https://pub.dev/packages/native_toolchain_c/versions/0.19.7/license) | 0.19.7 | BSD-3-Clause | транзитивная |
| [objective_c](https://pub.dev/packages/objective_c/versions/9.6.4/license) | 9.6.4 | BSD-3-Clause | транзитивная |
| [package_config](https://pub.dev/packages/package_config/versions/3.0.0/license) | 3.0.0 | BSD-3-Clause | транзитивная |
| [path](https://pub.dev/packages/path/versions/1.9.1/license) | 1.9.1 | BSD-3-Clause | прямая |
| [path_provider](https://pub.dev/packages/path_provider/versions/2.1.7/license) | 2.1.7 | BSD-3-Clause | прямая |
| [path_provider_android](https://pub.dev/packages/path_provider_android/versions/2.3.2/license) | 2.3.2 | BSD-3-Clause | транзитивная |
| [path_provider_foundation](https://pub.dev/packages/path_provider_foundation/versions/2.6.1/license) | 2.6.1 | BSD-3-Clause | транзитивная |
| [path_provider_linux](https://pub.dev/packages/path_provider_linux/versions/2.2.3/license) | 2.2.3 | BSD-3-Clause | транзитивная |
| [path_provider_platform_interface](https://pub.dev/packages/path_provider_platform_interface/versions/2.1.3/license) | 2.1.3 | BSD-3-Clause | транзитивная |
| [path_provider_windows](https://pub.dev/packages/path_provider_windows/versions/2.3.1/license) | 2.3.1 | BSD-3-Clause | транзитивная |
| [platform](https://pub.dev/packages/platform/versions/3.2.0/license) | 3.2.0 | BSD-3-Clause | транзитивная |
| [plugin_platform_interface](https://pub.dev/packages/plugin_platform_interface/versions/2.1.8/license) | 2.1.8 | BSD-3-Clause | транзитивная |
| [posix](https://pub.dev/packages/posix/versions/6.5.4/license) | 6.5.4 | MIT | транзитивная |
| [process](https://pub.dev/packages/process/versions/5.0.6/license) | 5.0.6 | BSD-3-Clause | транзитивная |
| [pub_semver](https://pub.dev/packages/pub_semver/versions/2.2.1/license) | 2.2.1 | BSD-3-Clause | транзитивная |
| [record_use](https://pub.dev/packages/record_use/versions/1.1.1/license) | 1.1.1 | BSD-3-Clause | транзитивная |
| [riverpod](https://pub.dev/packages/riverpod/versions/3.5.0/license) | 3.5.0 | MIT | транзитивная |
| [source_span](https://pub.dev/packages/source_span/versions/1.10.2/license) | 1.10.2 | BSD-3-Clause | транзитивная |
| [sqlite3](https://pub.dev/packages/sqlite3/versions/3.9.4/license) | 3.9.4 | MIT | прямая |
| [stack_trace](https://pub.dev/packages/stack_trace/versions/1.12.2/license) | 1.12.2 | BSD-3-Clause | транзитивная |
| [state_notifier](https://pub.dev/packages/state_notifier/versions/1.0.0/license) | 1.0.0 | MIT | транзитивная |
| [stream_channel](https://pub.dev/packages/stream_channel/versions/2.1.4/license) | 2.1.4 | BSD-3-Clause | транзитивная |
| [string_scanner](https://pub.dev/packages/string_scanner/versions/1.4.1/license) | 1.4.1 | BSD-3-Clause | транзитивная |
| [sync_http](https://pub.dev/packages/sync_http/versions/0.3.2/license) | 0.3.2 | BSD-3-Clause | транзитивная |
| [term_glyph](https://pub.dev/packages/term_glyph/versions/1.2.2/license) | 1.2.2 | BSD-3-Clause | транзитивная |
| [test_api](https://pub.dev/packages/test_api/versions/0.7.14/license) | 0.7.14 | BSD-3-Clause | транзитивная |
| [typed_data](https://pub.dev/packages/typed_data/versions/1.4.0/license) | 1.4.0 | BSD-3-Clause | транзитивная |
| [uuid](https://pub.dev/packages/uuid/versions/4.7.0/license) | 4.7.0 | MIT | транзитивная |
| [vector_math](https://pub.dev/packages/vector_math/versions/2.4.4/license) | 2.4.4 | BSD-3-Clause | транзитивная |
| [vm_service](https://pub.dev/packages/vm_service/versions/15.4.0/license) | 15.4.0 | BSD-3-Clause | транзитивная |
| [web](https://pub.dev/packages/web/versions/1.1.2/license) | 1.1.2 | BSD-3-Clause | транзитивная |
| [webdriver](https://pub.dev/packages/webdriver/versions/3.2.0/license) | 3.2.0 | Apache-2.0 | транзитивная |
| [xdg_directories](https://pub.dev/packages/xdg_directories/versions/1.1.0/license) | 1.1.0 | BSD-3-Clause | транзитивная |
| [yaml](https://pub.dev/packages/yaml/versions/3.1.4/license) | 3.1.4 | MIT | транзитивная |

## Компоненты Flutter SDK

- flutter
- flutter_driver
- flutter_localizations
- flutter_test
- flutter_web_plugins
- fuchsia_remote_debug_protocol
- integration_test
- sky_engine

Номер 0.0.0 у SDK-пакетов в разрешённом графе — техническое значение. Точный выпуск задаёт закреплённая ревизия Flutter.
