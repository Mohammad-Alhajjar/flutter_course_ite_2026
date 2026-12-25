import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:theme_manager_and_core_folder_example_with_bloc/core/blocs/theme_bloc/theme_bloc.dart';
import 'package:theme_manager_and_core_folder_example_with_bloc/core/constants/app_assets.dart';
import 'package:theme_manager_and_core_folder_example_with_bloc/core/constants/app_keys.dart';
import 'package:theme_manager_and_core_folder_example_with_bloc/core/theme/app_theme.dart';
import 'package:theme_manager_and_core_folder_example_with_bloc/main.dart';
import 'package:theme_manager_and_core_folder_example_with_bloc/pages/settings_page.dart';

void main() {
  testWidgets('Theme switch updates ThemeBloc and saves preference', (
    WidgetTester tester,
  ) async {
    WidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
    final prefs = await SharedPreferences.getInstance();
    storage = prefs;
    final themeBloc = ThemeBloc();
    addTearDown(themeBloc.close);

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('ar')],
        path: AppAssets.translationsPath,
        fallbackLocale: const Locale('en'),
        saveLocale: true,
        child: BlocProvider.value(
          value: themeBloc,
          child: BlocBuilder<ThemeBloc, ThemeState>(
            builder: (context, state) {
              return MaterialApp(
                localizationsDelegates: context.localizationDelegates,
                supportedLocales: context.supportedLocales,
                locale: context.locale,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: state is DarkTheme
                    ? ThemeMode.dark
                    : ThemeMode.light,
                home: const SettingsPage(),
              );
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(themeBloc.state, isA<LightTheme>());
    expect(tester.widget<Switch>(find.byType(Switch)).value, isFalse);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    expect(themeBloc.state, isA<DarkTheme>());
    expect(tester.widget<Switch>(find.byType(Switch)).value, isTrue);
    expect(prefs.getBool(AppKeys.isDarkThemeKey), isTrue);
  });
}
