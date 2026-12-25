import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/blocs/theme_bloc/theme_bloc.dart';
import '../core/i18n/local_keys.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          LocalKeys.settings,
          style: Theme.of(context).textTheme.headlineMedium,
        ).tr(),
      ),
      body: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, state) {
          final isDark = state is DarkTheme; // true or false
          final isArabic = context.locale.languageCode == 'ar';

          return ListView(
            children: [
              SwitchListTile(
                title: Text(
                  LocalKeys.darkMode,
                  style: Theme.of(context).textTheme.titleMedium,
                ).tr(),
                subtitle: Text(LocalKeys.darkModeSubtitle).tr(),
                secondary: Icon(
                  isDark ? Icons.dark_mode : Icons.light_mode,
                  color: Theme.of(context).colorScheme.primary,
                ),
                value: isDark,
                onChanged: (_) {
                  context.read<ThemeBloc>().add(ChangeTheme());
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.language,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: Text(
                  LocalKeys.language,
                  style: Theme.of(context).textTheme.titleMedium,
                ).tr(),
                trailing: Text(
                  isArabic
                      ? Text(LocalKeys.arabic).tr().data ?? ''
                      : Text(LocalKeys.english).tr().data ?? '',
                ),
                onTap: () {
                  context.setLocale(
                    isArabic ? const Locale('en') : const Locale('ar'),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
