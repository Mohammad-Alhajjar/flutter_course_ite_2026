import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/i18n/local_keys.dart';
import '../core/providers/theme_provider.dart';
import '../core/resources/app_sizes.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(LocalKeys.settings.tr())),
      body: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return ListView(
            padding: AppSizes.paddingAll16,
            children: [
              Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    ListTile(
                      contentPadding: AppSizes.paddingAll16,
                      leading: Icon(
                        themeProvider.isDarkTheme
                            ? Icons.dark_mode_rounded
                            : Icons.light_mode_rounded,
                      ),
                      title: Text(LocalKeys.darkMode.tr()),
                      trailing: Switch(
                        value: themeProvider.isDarkTheme,
                        onChanged: (value) {
                          context.read<ThemeProvider>().toggleTheme();
                        },
                      ),
                    ),
                    const Divider(),
                    ListTile(
                      contentPadding: AppSizes.paddingAll16,
                      leading: const Icon(Icons.language_rounded),
                      title: Text(LocalKeys.language.tr()),
                      trailing: DropdownButton<String>(
                        value: context.locale.languageCode,
                        underline: const SizedBox.shrink(),
                        borderRadius: BorderRadius.circular(AppSizes.radius12),
                        style: theme.textTheme.bodyLarge,
                        items: [
                          DropdownMenuItem(
                            value: 'en',
                            child: Text(LocalKeys.english.tr()),
                          ),
                          DropdownMenuItem(
                            value: 'ar',
                            child: Text(LocalKeys.arabic.tr()),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            context.setLocale(Locale(value));
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
