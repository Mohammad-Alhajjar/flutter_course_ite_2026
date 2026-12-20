import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/localization/locale_cubit.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';

/// Member profile with persisted language (AR/EN) and theme (Light/Dark/System) settings.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.onSignedOut});

  final VoidCallback onSignedOut;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final authState = context.watch<AuthCubit>().state;
    final currentLocale = context.watch<LocaleCubit>().state;
    final currentTheme = context.watch<ThemeCubit>().state;

    final user = authState is AuthAuthenticated ? authState.user : null;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.profileTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppTokens.spaceMd),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundImage: AssetImage(
                        user?.avatarAsset ?? AppAssets.avatarStudent,
                      ),
                    ),
                    const SizedBox(width: AppTokens.spaceMd),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user?.fullName ?? 'Tariq Al-Mansoor',
                            style: theme.textTheme.titleMedium,
                          ),
                          if (user != null)
                            Directionality(
                              textDirection: TextDirection.ltr,
                              child: Text(
                                user.phoneNumber,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTokens.spaceLg),
            Text(l10n.languageSetting, style: theme.textTheme.titleMedium),
            const SizedBox(height: AppTokens.spaceSm),
            SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'en', label: Text(l10n.englishLabel)),
                ButtonSegment(value: 'ar', label: Text(l10n.arabicLabel)),
              ],
              selected: {currentLocale.languageCode},
              onSelectionChanged: (selection) {
                context.read<LocaleCubit>().setLanguage(selection.first);
              },
            ),
            const SizedBox(height: AppTokens.spaceLg),
            Text(l10n.themeSetting, style: theme.textTheme.titleMedium),
            const SizedBox(height: AppTokens.spaceSm),
            SegmentedButton<ThemeMode>(
              segments: [
                ButtonSegment(
                  value: ThemeMode.light,
                  label: Text(l10n.themeLight),
                ),
                ButtonSegment(
                  value: ThemeMode.dark,
                  label: Text(l10n.themeDark),
                ),
                ButtonSegment(
                  value: ThemeMode.system,
                  label: Text(l10n.themeSystem),
                ),
              ],
              selected: {currentTheme},
              onSelectionChanged: (selection) {
                context.read<ThemeCubit>().setThemeMode(selection.first);
              },
            ),
            const SizedBox(height: AppTokens.spaceLg),
            Container(
              padding: const EdgeInsets.all(AppTokens.space3),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainer,
                borderRadius: AppTokens.borderRadiusDefault,
              ),
              child: Text(
                l10n.mockDataNotice,
                style: theme.textTheme.labelSmall,
              ),
            ),
            const SizedBox(height: AppTokens.spaceLg),
            OutlinedButton.icon(
              onPressed: () async {
                await context.read<AuthCubit>().signOut();
                if (context.mounted) {
                  onSignedOut();
                }
              },
              icon: const Icon(Icons.logout_rounded),
              label: Text(l10n.signOutButton),
            ),
          ],
        ),
      ),
    );
  }
}
