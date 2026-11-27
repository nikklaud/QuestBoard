import 'dart:ui';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quest_board/settings/data/repo/abstract_settings_repo.dart';

part 'locale_state.dart';

class LocaleCubit extends Cubit<LocaleState> {
  LocaleCubit({required this._settingsRepo})
    : super(const LocaleState(locale: Locale('en'))) {
    _loadSavedLocale();
  }

  static const supportedLocales = [Locale('en'), Locale('ru')];

  final AbstractSettingsRepo _settingsRepo;

  Future<void> setLocale(Locale locale) async {
    final normalized = _normalizeLocale(locale.languageCode);
    emit(LocaleState(locale: normalized));
    await _settingsRepo.setLocaleCode(normalized.languageCode);
  }

  void _loadSavedLocale() {
    final savedCode = _settingsRepo.getLocaleCode();
    if (savedCode != null) {
      emit(LocaleState(locale: _normalizeLocale(savedCode)));
      return;
    }

    final systemCode = PlatformDispatcher.instance.locale.languageCode;
    emit(LocaleState(locale: _normalizeLocale(systemCode)));
  }

  Locale _normalizeLocale(String languageCode) {
    return languageCode == 'ru' ? const Locale('ru') : const Locale('en');
  }
}
