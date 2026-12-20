import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../storage/app_preferences.dart';

/// Manages Light / Dark / System theme mode and persists user selection.
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this._preferences, {ThemeMode initialMode = ThemeMode.light})
    : super(initialMode);

  final AppPreferences _preferences;

  static Future<ThemeCubit> load(AppPreferences preferences) async {
    final stored = await preferences.getThemeMode();
    return ThemeCubit(preferences, initialMode: _fromString(stored));
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (state == mode) {
      return;
    }
    emit(mode);
    await _preferences.setThemeMode(_toString(mode));
  }

  static ThemeMode _fromString(String? value) {
    return switch (value) {
      'dark' => ThemeMode.dark,
      'system' => ThemeMode.system,
      _ => ThemeMode.light,
    };
  }

  static String _toString(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
      ThemeMode.light => 'light',
    };
  }
}
