import 'package:material_ui/material_ui.dart';
import '../settings/domain/preferences.dart';

/// Both translations are required at every call site.
final class Strings {
  const Strings(this.english);
  final bool english;
  static Strings of(BuildContext context) => Strings(Localizations.localeOf(context).languageCode == 'en');
  String _t(String ru, String en) => english ? en : ru;
  String get library => _t('Библиотека', 'Library');
  String get settings => _t('Настройки', 'Settings');
  String get diagnostics => _t('Диагностика', 'Diagnostics');
  String get empty => _t('Здесь будут ваши книги', 'Your books will appear here');
  String get stage => _t('В этой версии можно настроить язык и оформление. Импорт и чтение пока недоступны.',
    'You can set the language and appearance in this version. Importing and reading are not available yet.');
  String get style => _t('Настроить оформление', 'Customize appearance');
  String get offline => _t('Без подключения к сети', 'Works offline');
  String get device => _t('Настройки сохраняются на этом устройстве.', 'Settings stay on this device.');
  String get language => _t('Язык интерфейса', 'Interface language');
  String get appearance => _t('Оформление', 'Appearance');
  String mode(Appearance value) => switch (value) {
    Appearance.system => _t('Как в системе', 'System'),
    Appearance.light => _t('Светлое', 'Light'),
    Appearance.dark => _t('Тёмное', 'Dark'),
  };
  String get licenses => _t('Лицензии', 'Licenses');
  String get privacy => _t('Журнал содержит только коды последних событий этого запуска. Копирование помещает их в буфер обмена.',
    'Only recent event codes from this session are listed. Copying sends them to your clipboard.');
  String get copy => _t('Скопировать журнал', 'Copy log');
  String get copied => _t('Журнал скопирован', 'Log copied');
  String get copyFailed => _t('Буфер обмена недоступен', 'Clipboard unavailable');
  String get saveFailed => _t('Не удалось сохранить настройку', 'Could not save setting');
  String get storageFailed => _t('Не удалось открыть настройки устройства.', 'Could not open device settings.');
  String get retry => _t('Повторить', 'Retry');
  String get missing => _t('Раздел не найден', 'Page not found');
  String get back => _t('Вернуться в библиотеку', 'Back to library');
}
