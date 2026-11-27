abstract class AbstractSettingsRepo {
  bool isDarkThemeSelected();
  Future<void> setDarkThemeSelected(bool selected);
  String? getLocaleCode();
  Future<void> setLocaleCode(String localeCode);
}
