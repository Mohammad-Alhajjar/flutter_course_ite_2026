import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../storage/app_preferences.dart';

/// Manages the active application locale (`en` / `ar`) and persists it.
class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._preferences, {Locale initialLocale = const Locale('en')})
    : super(initialLocale);

  final AppPreferences _preferences;

  static Future<LocaleCubit> load(AppPreferences preferences) async {
    final code = await preferences.getLanguageCode();
    return LocaleCubit(preferences, initialLocale: Locale(code ?? 'en'));
  }

  Future<void> setLanguage(String languageCode) async {
    final normalized = languageCode == 'ar' ? 'ar' : 'en';
    if (state.languageCode == normalized) {
      return;
    }
    emit(Locale(normalized));
    await _preferences.setLanguageCode(normalized);
  }
}
