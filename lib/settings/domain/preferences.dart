enum Language { ru, en }
enum Appearance { system, light, dark }

final class Preferences {
  const Preferences({this.language = Language.ru, this.appearance = Appearance.system});
  final Language language;
  final Appearance appearance;

  Preferences withLanguage(Language value) => Preferences(language: value, appearance: appearance);
  Preferences withAppearance(Appearance value) => Preferences(language: language, appearance: value);
}

abstract interface class PreferenceStore {
  Future<Preferences> load();
  Future<void> save(Preferences preferences);
  Future<void> close();
}
