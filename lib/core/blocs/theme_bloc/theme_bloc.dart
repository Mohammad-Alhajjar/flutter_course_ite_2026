// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../main.dart';
import '../../constants/app_keys.dart';

part 'theme_event.dart';
part 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(LightTheme()) {
    
    on<ChangeTheme>((event, emit) {
      bool isDark = storage.getBool(AppKeys.isDarkThemeKey) ?? false;
      emit(isDark ? LightTheme() : DarkTheme());
      storage.setBool(AppKeys.isDarkThemeKey, !isDark);
    });

    on<InitTheme>((event, emit) {
      bool isDark = storage.getBool(AppKeys.isDarkThemeKey) ?? false;
      emit(isDark ? DarkTheme() : LightTheme());
    });
  }
}
