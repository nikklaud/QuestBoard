import 'package:quest_board/settings/data/repo/abstract_settings_repo.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsRepo extends AbstractSettingsRepo {
  final SharedPreferences preferences;

  SettingsRepo({required this.preferences});

  static const _isDarkThemeSelectedKey = 'dark_theme_selected';
  static const _localeCodeKey = 'locale_code';

  @override
  Future<void> setDarkThemeSelected(bool selected) async {
    await preferences.setBool(_isDarkThemeSelectedKey, selected);
  }

  @override
  bool isDarkThemeSelected() {
    final value = preferences.getBool(_isDarkThemeSelectedKey);
    return value ?? false;
  }

  @override
  String? getLocaleCode() {
    return preferences.getString(_localeCodeKey);
  }

  @override
  Future<void> setLocaleCode(String localeCode) async {
    await preferences.setString(_localeCodeKey, localeCode);
  }
}
