part of 'theme_bloc.dart';

@immutable
sealed class ThemeEvent {}

class ChangeTheme extends ThemeEvent {}

class InitTheme extends ThemeEvent {}
